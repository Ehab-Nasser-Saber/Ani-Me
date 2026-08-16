import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/global_widgets/image_with_shimmer.dart';

const _placeholderImage =
    'https://upload.wikimedia.org/wikipedia/commons/thumb/6/65/No-Image-Placeholder.svg/1665px-No-Image-Placeholder.svg.png';

/// REFACTOR: replaces AnimeGridViewCard + MangaGridViewCard. It no longer
/// knows about AnimeData/MangaData — the caller passes the image, title and
/// tap behaviour.
class MediaGridViewCard extends StatelessWidget {
  const MediaGridViewCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.onTap,
  });

  final String? imageUrl;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: AspectRatio(
            aspectRatio: 2 / 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: ImageWithShimmer(
                imageUrl: imageUrl ?? _placeholderImage,
                width: double.infinity,
                height: 10.h,
              ),
            ),
          ),
        ),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
