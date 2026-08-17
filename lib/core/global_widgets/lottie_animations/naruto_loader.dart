import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

import '../../theme/app_theme.dart';

/// Loading overlay with the bundled Naruto animation.
class ProcessingOverLay extends StatelessWidget {
  const ProcessingOverLay({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 20.h,
          width: 20.h,
          child: Lottie.asset('assets/images/naruto_eating_ramen.json'),
        ),
        Padding(
          padding: EdgeInsets.only(top: 2.h),
          child: Text(
            "Loading...",
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).textColor,
                ),
          ),
        ),
      ],
    );
  }
}
