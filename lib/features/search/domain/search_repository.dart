import 'package:dartz/dartz.dart';

import '../../../core/error/failures.dart';
import '../../top_anime/data/models/top_anime_model.dart';
import '../../top_manga/data/models/top_manga_model.dart';

/// REFACTOR: replaces AnimeSearchRepository + MangaSearchRepository.
/// The Jikan search responses have the exact same shape as the top-anime /
/// top-manga responses, so the (previously duplicated) AnimeSearchModel and
/// MangaSearchModel trees were deleted and TopAnimeModel / TopMangaModel are
/// reused here.
abstract class SearchRepository {
  Future<Either<Failure, TopAnimeModel>> searchAnime(String query);
  Future<Either<Failure, TopMangaModel>> searchManga(String query);
}
