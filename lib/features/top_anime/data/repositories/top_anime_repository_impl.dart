import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/error/safe_api_call.dart';
import '../../domain/repositories/top_anime_repository.dart';
import '../data_sources/top_anime_remote_data_source.dart';
import '../models/top_anime_model.dart';

class TopAnimeRepositoryImpl implements TopAnimeRepository {
  final TopAnimeRemoteDataSource remoteDataSource;

  TopAnimeRepositoryImpl({required this.remoteDataSource});

  // REFACTOR: connectivity check + exception mapping moved to safeApiCall.
  @override
  Future<Either<Failure, TopAnimeModel>> getTopAnimes(pageIndex) =>
      safeApiCall(() => remoteDataSource.getTopAnimes(pageIndex));
}
