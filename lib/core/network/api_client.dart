import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../error/exception.dart';
import '../util/constants.dart';

/// Shared helper for all Jikan calls: proper URL encoding, a short retry on
/// 429/5xx, and network-level failures mapped to [OfflineException].
class JikanApiClient {
  JikanApiClient(this._client);

  final http.Client _client;

  static const _maxRetries = 2;
  static const _timeout = Duration(seconds: 15);

  // Spaces requests at least 350ms apart, shared across all instances, to
  // stay under Jikan's ~3 req/sec rate limit.
  static const _minRequestInterval = Duration(milliseconds: 350);
  static Future<void> _throttleGate = Future.value();
  static DateTime? _lastRequestAt;

  static Future<void> _throttle() {
    final gate = _throttleGate.then((_) async {
      final now = DateTime.now();
      final lastRequestAt = _lastRequestAt;
      if (lastRequestAt != null) {
        final elapsed = now.difference(lastRequestAt);
        if (elapsed < _minRequestInterval) {
          await Future.delayed(_minRequestInterval - elapsed);
        }
      }
      _lastRequestAt = DateTime.now();
    });
    _throttleGate = gate;
    return gate;
  }

  static const _headers = {
    'Accept': 'application/json',
    'User-Agent': 'AniMe/1.0 (Flutter; +https://github.com)',
  };

  /// Builds a properly percent-encoded URI for a Jikan endpoint.
  static Uri buildUri(String path, [Map<String, String>? queryParameters]) {
    return Uri.parse('$baseUrl$path').replace(
      queryParameters:
          (queryParameters == null || queryParameters.isEmpty)
              ? null
              : queryParameters,
    );
  }

  /// GET + JSON decode with a short retry on 429 / 5xx.
  Future<Map<String, dynamic>> getJson(Uri uri) async {
    http.Response response = await _get(uri);

    var attempt = 0;
    while (_isRetryable(response.statusCode) && attempt < _maxRetries) {
      attempt++;
      await Future.delayed(_retryDelay(response, attempt));
      response = await _get(uri);
    }

    _log(uri, response);

    if (response.statusCode == 200) {
      try {
        return json.decode(utf8.decode(response.bodyBytes))
            as Map<String, dynamic>;
      } catch (e) {
        if (kDebugMode) debugPrint('[Jikan] JSON decode failed: $e');
        throw ServerException();
      }
    }

    if (response.statusCode == 429) {
      throw RateLimitException();
    }
    throw ServerException();
  }

  /// The request itself. Anything thrown at this level (SocketException,
  /// ClientException, timeout, DNS failure...) means the server was never
  /// reached -> treat as offline.
  Future<http.Response> _get(Uri uri) async {
    await _throttle();
    try {
      return await _client.get(uri, headers: _headers).timeout(_timeout);
    } on TimeoutException {
      if (kDebugMode) debugPrint('[Jikan] TIMEOUT GET $uri');
      throw OfflineException();
    } catch (e) {
      if (kDebugMode) debugPrint('[Jikan] NETWORK ERROR GET $uri -> $e');
      throw OfflineException();
    }
  }

  void _log(Uri uri, http.Response response) {
    if (!kDebugMode) return;
    debugPrint('[Jikan] GET $uri -> ${response.statusCode}');
    if (response.statusCode != 200) {
      final body = utf8.decode(response.bodyBytes, allowMalformed: true);
      debugPrint(
          '[Jikan] body: ${body.substring(0, body.length > 300 ? 300 : body.length)}');
    }
  }

  bool _isRetryable(int statusCode) =>
      statusCode == 429 || statusCode == 500 || statusCode == 503;

  Duration _retryDelay(http.Response response, int attempt) {
    final retryAfter = response.headers['retry-after'];
    final seconds = retryAfter != null ? int.tryParse(retryAfter) : null;
    if (seconds != null && seconds > 0 && seconds <= 5) {
      return Duration(seconds: seconds);
    }
    return Duration(seconds: attempt);
  }
}
