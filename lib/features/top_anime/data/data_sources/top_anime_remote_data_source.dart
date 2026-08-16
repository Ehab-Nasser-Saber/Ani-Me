import 'package:http/http.dart' as http;

import '../../../../core/network/api_client.dart';
import '../models/top_anime_model.dart';

abstract class TopAnimeRemoteDataSource {
  Future<TopAnimeModel> getTopAnimes(int pageIndex);
}

class TopAnimeRemoteDataSourceImpl implements TopAnimeRemoteDataSource {
  final http.Client client;
  late final JikanApiClient _api = JikanApiClient(client);

  TopAnimeRemoteDataSourceImpl({required this.client});

  @override
  Future<TopAnimeModel> getTopAnimes(int pageIndex) async {
    final uri = JikanApiClient.buildUri('/top/anime', {'page': '$pageIndex'});
    final decodedJson = await _api.getJson(uri);
    return TopAnimeModel.fromJson(decodedJson);
  }
}
