import 'package:dartz/dartz.dart';

import '../../../core/error/failures.dart';
import '../../../core/error/safe_api_call.dart';
import '../../top_anime/data/models/top_anime_model.dart';
import '../../top_manga/data/models/top_manga_model.dart';
import '../domain/search_repository.dart';
import 'search_remote_data_source.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource remoteDataSource;

  SearchRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, TopAnimeModel>> searchAnime(String query) =>
      safeApiCall(() => remoteDataSource.searchAnime(query));

  @override
  Future<Either<Failure, TopMangaModel>> searchManga(String query) =>
      safeApiCall(() => remoteDataSource.searchManga(query));
}
