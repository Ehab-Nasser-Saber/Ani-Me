import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/error/safe_api_call.dart';
import '../../domain/repositories/top_manga_repository.dart';
import '../data_sources/top_manga_remote_data_source.dart';
import '../models/top_manga_model.dart';

class TopMangaRepositoryImpl implements TopMangaRepository {
  final TopMangaRemoteDataSource remoteDataSource;

  TopMangaRepositoryImpl({required this.remoteDataSource});

  // REFACTOR: connectivity check + exception mapping moved to safeApiCall.
  @override
  Future<Either<Failure, TopMangaModel>> getTopMangas(pageIndex) =>
      safeApiCall(() => remoteDataSource.getTopMangas(pageIndex));
}
