import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

/// REFACTOR: AnimeCustomSlider and MangaCustomSlider were byte-identical
/// except for the class name. Merged into one shared widget.
class MediaCarouselSlider extends StatelessWidget {
  final Widget Function(BuildContext context, int itemIndex, int) itemBuilder;

  const MediaCarouselSlider({
    required this.itemBuilder,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return CarouselSlider.builder(
      itemCount: 5,
      options: CarouselOptions(
        viewportFraction: 1,
        height: size.height * 0.46,
        autoPlay: true,
      ),
      itemBuilder: itemBuilder,
    );
  }
}
