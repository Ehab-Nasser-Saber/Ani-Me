import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

import 'exception.dart';
import 'failures.dart';

/// Single place where exceptions are translated into Failures.
Future<Either<Failure, T>> safeApiCall<T>(Future<T> Function() call) async {
  try {
    return Right(await call());
  } on OfflineException {
    return Left(OfflineFailure());
  } on RateLimitException {
    return Left(RateLimitFailure());
  } on ServerException {
    return Left(ServerFailure());
  } catch (e, stack) {
    if (kDebugMode) {
      debugPrint('[safeApiCall] unexpected: $e');
      debugPrint('$stack');
    }
    return Left(ServerFailure());
  }
}
