import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/strings/failure_message_mapper.dart';
import '../../../top_anime/data/models/top_anime_model.dart';
import '../../../top_manga/data/models/top_manga_model.dart';
import '../../domain/search_repository.dart';

/// REFACTOR: AnimeSearchBloc and MangaSearchBloc were exact copies of each
/// other (events, states, and bloc — 6 files). They are now two one-line
/// subclasses of a single generic [MediaSearchBloc].

// ----- events -----
abstract class MediaSearchEvent extends Equatable {
  const MediaSearchEvent();

  @override
  List<Object> get props => [];
}

class MediaSearchQueryChanged extends MediaSearchEvent {
  final String query;

  const MediaSearchQueryChanged(this.query);

  @override
  List<Object> get props => [query];
}

// ----- states -----
abstract class MediaSearchState<T> extends Equatable {
  const MediaSearchState();

  @override
  List<Object> get props => [];
}

class MediaSearchInitial<T> extends MediaSearchState<T> {}

class MediaSearchLoading<T> extends MediaSearchState<T> {}

class MediaSearchLoaded<T> extends MediaSearchState<T> {
  final T results;

  const MediaSearchLoaded(this.results);

  @override
  List<Object> get props => [results as Object];
}

class MediaSearchError<T> extends MediaSearchState<T> {
  final String message;

  const MediaSearchError(this.message);

  @override
  List<Object> get props => [message];
}

// ----- bloc -----
typedef SearchCall<T> = Future<Either<Failure, T>> Function(String query);

class MediaSearchBloc<T> extends Bloc<MediaSearchEvent, MediaSearchState<T>> {
  final SearchCall<T> _search;

  MediaSearchBloc(this._search) : super(MediaSearchInitial<T>()) {
    on<MediaSearchQueryChanged>((event, emit) async {
      final query = event.query.trim();

      // Empty query (e.g. clear button) just resets the view — no API call.
      if (query.isEmpty) {
        emit(MediaSearchInitial<T>());
        return;
      }

      emit(MediaSearchLoading<T>());
      final result = await _search(query);
      emit(result.fold(
        (failure) => MediaSearchError<T>(mapFailureToMessage(failure)),
        (data) => MediaSearchLoaded<T>(data),
      ));
    });
  }
}

/// Concrete types so BlocProvider / context.read can tell them apart.
class AnimeSearchBloc extends MediaSearchBloc<TopAnimeModel> {
  AnimeSearchBloc(SearchRepository repository) : super(repository.searchAnime);
}

class MangaSearchBloc extends MediaSearchBloc<TopMangaModel> {
  MangaSearchBloc(SearchRepository repository) : super(repository.searchManga);
}
