import 'package:flutter/material.dart';

import '../color/colors.dart';

/// Toggles between anime and manga mode. Shows the icon for the mode you'd
/// switch TO (a TV for anime, a book for manga) instead of a text label, so
/// there's no button-background/text-color contrast to get wrong.
class MediaTypeToggleButton extends StatelessWidget {
  const MediaTypeToggleButton({
    super.key,
    required this.isAnime,
    required this.onToggle,
  });

  final bool isAnime;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onToggle,
      tooltip: isAnime ? 'Switch to Manga' : 'Switch to Anime',
      style: IconButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
      ),
      icon: Icon(isAnime ? Icons.menu_book_rounded : Icons.live_tv_rounded),
    );
  }
}
