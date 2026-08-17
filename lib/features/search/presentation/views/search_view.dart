import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/global_widgets/lottie_animations/naruto_loader.dart';
import '../../../../core/global_widgets/media_type_toggle_button.dart';
import '../../../../core/global_widgets/message_display_widget.dart';
import '../../../../core/navigation/custom_navigation.dart';
import '../../../../core/navigation/routes.dart';
import '../../../../injection_container.dart';
import '../../../top_anime/data/models/top_anime_model.dart';
import '../../../top_manga/data/models/top_manga_model.dart';
import '../bloc/media_search_bloc.dart';
import '../widgets/media_grid_view_card.dart';
import '../widgets/media_search_bar.dart';
import '../widgets/media_search_grid_view.dart';
import '../widgets/search_text.dart';

/// REFACTOR: the anime and manga halves of this screen used to be built from
/// two parallel sets of blocs/bars/grids/cards. Both now share the generic
/// MediaSearchBloc + MediaSearchBar + MediaSearchGridView + MediaGridViewCard.
class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<AnimeSearchBloc>()),
        BlocProvider(create: (context) => sl<MangaSearchBloc>()),
      ],
      child: const SearchWidget(),
    );
  }
}

class SearchWidget extends StatefulWidget {
  const SearchWidget({super.key});

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  bool isAnime = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.only(top: 12, left: 16, right: 16),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: isAnime
                          ? MediaSearchBar(
                              // Distinct keys force a fresh State per mode
                              // instead of reusing one TextEditingController.
                              key: const ValueKey('anime-search-bar'),
                              hintText: 'Search for Anime...',
                              onQuery: (query) => context
                                  .read<AnimeSearchBloc>()
                                  .add(MediaSearchQueryChanged(query)),
                            )
                          : MediaSearchBar(
                              key: const ValueKey('manga-search-bar'),
                              hintText: 'Search for Manga...',
                              onQuery: (query) => context
                                  .read<MangaSearchBloc>()
                                  .add(MediaSearchQueryChanged(query)),
                            ),
                    ),
                    const SizedBox(width: 8),
                    MediaTypeToggleButton(
                      isAnime: isAnime,
                      onToggle: () => setState(() => isAnime = !isAnime),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                if (isAnime) _buildAnimeResults() else _buildMangaResults(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimeResults() {
    return BlocBuilder<AnimeSearchBloc, MediaSearchState<TopAnimeModel>>(
      builder: (context, state) {
        if (state is MediaSearchLoading<TopAnimeModel>) {
          return const ProcessingOverLay();
        } else if (state is MediaSearchLoaded<TopAnimeModel>) {
          final results = state.results.data ?? [];
          return MediaSearchGridView(
            itemCount: results.length,
            itemBuilder: (context, index) {
              final anime = results[index];
              return MediaGridViewCard(
                imageUrl: anime.images?.jpg?.imageUrl,
                title: anime.titleEnglish ?? anime.title ?? 'Unknown title',
                onTap: () => CustomNavigator.push(Routes.animeDetails,
                    arguments: anime),
              );
            },
          );
        } else if (state is MediaSearchError<TopAnimeModel>) {
          return MessageDisplayWidget(message: state.message);
        }
        return SearchText(isAnime: isAnime);
      },
    );
  }

  Widget _buildMangaResults() {
    return BlocBuilder<MangaSearchBloc, MediaSearchState<TopMangaModel>>(
      builder: (context, state) {
        if (state is MediaSearchLoading<TopMangaModel>) {
          return const ProcessingOverLay();
        } else if (state is MediaSearchLoaded<TopMangaModel>) {
          final results = state.results.data ?? [];
          return MediaSearchGridView(
            itemCount: results.length,
            itemBuilder: (context, index) {
              final manga = results[index];
              return MediaGridViewCard(
                imageUrl: manga.images?.jpg?.imageUrl,
                title: manga.titleEnglish ?? manga.title ?? 'Unknown title',
                onTap: () => CustomNavigator.push(Routes.mangaDetails,
                    arguments: manga),
              );
            },
          );
        } else if (state is MediaSearchError<TopMangaModel>) {
          return MessageDisplayWidget(message: state.message);
        }
        return SearchText(isAnime: isAnime);
      },
    );
  }
}
