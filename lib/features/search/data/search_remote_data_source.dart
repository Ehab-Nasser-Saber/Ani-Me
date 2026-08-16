import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../top_anime/data/models/top_anime_model.dart';
import '../../top_manga/data/models/top_manga_model.dart';

/// REFACTOR: one data source instead of two near-identical ones.
abstract class SearchRemoteDataSource {
  Future<TopAnimeModel> searchAnime(String query);
  Future<TopMangaModel> searchManga(String query);
}

class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final http.Client client;
  late final JikanApiClient _api = JikanApiClient(client);

  SearchRemoteDataSourceImpl({required this.client});

  @override
  Future<TopAnimeModel> searchAnime(String query) async {
    final uri = JikanApiClient.buildUri('/anime', {'q': query.trim()});
    return TopAnimeModel.fromJson(await _api.getJson(uri));
  }

  @override
  Future<TopMangaModel> searchManga(String query) async {
    final uri = JikanApiClient.buildUri('/manga', {'q': query.trim()});
    return TopMangaModel.fromJson(await _api.getJson(uri));
  }
}
