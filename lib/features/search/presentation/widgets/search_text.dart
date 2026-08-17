import 'package:flutter/material.dart';

import '../../../../core/color/colors.dart';

class SearchText extends StatelessWidget {
  const SearchText({
    super.key,
    required this.isAnime,
  });

  final bool isAnime;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Expanded(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.search_rounded,
                size: 56,
                color: primaryColor.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              Text(
                isAnime ? 'Search Anime' : 'Search Manga',
                textAlign: TextAlign.center,
                style: textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Text(
                isAnime
                    ? 'Type a title above to find anime.'
                    : 'Type a title above to find manga.',
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
