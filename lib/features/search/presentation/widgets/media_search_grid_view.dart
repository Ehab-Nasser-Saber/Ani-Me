import 'package:flutter/material.dart';

import 'no_results.dart';

/// REFACTOR: replaces AnimeSearchGridView + MangaSearchGridView.
class MediaSearchGridView extends StatelessWidget {
  const MediaSearchGridView({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) {
    return itemCount == 0
        ? const NoResults()
        : Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(vertical: 12),
              itemCount: itemCount,
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.55,
              ),
              itemBuilder: itemBuilder,
            ),
          );
  }
}
