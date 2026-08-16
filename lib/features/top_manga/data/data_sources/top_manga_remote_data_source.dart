import 'package:http/http.dart' as http;

import '../../../../core/network/api_client.dart';
import '../models/top_manga_model.dart';

abstract class TopMangaRemoteDataSource {
  Future<TopMangaModel> getTopMangas(int pageIndex);
}

class TopMangaRemoteDataSourceImpl implements TopMangaRemoteDataSource {
  final http.Client client;
  late final JikanApiClient _api = JikanApiClient(client);

  TopMangaRemoteDataSourceImpl({required this.client});

  @override
  Future<TopMangaModel> getTopMangas(int pageIndex) async {
    final uri = JikanApiClient.buildUri('/top/manga', {'page': '$pageIndex'});
    final decodedJson = await _api.getJson(uri);
    return TopMangaModel.fromJson(decodedJson);
  }
}
