import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../color/colors.dart';
import '../../theme/app_theme.dart';

/// FIX: this widget used `Lottie.network` pointing at
/// assets7.lottiefiles.com — LottieFiles took that CDN down, so every
/// loading screen tried (and failed) to download a dead animation on each
/// build. It's now a lightweight local loader. The "Loading" text color was
/// also hardcoded to Colors.black, which made it invisible in dark mode.
class ProcessingOverLay extends StatelessWidget {
  const ProcessingOverLay({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 6.h,
          width: 6.h,
          child: const CircularProgressIndicator(
            color: primaryColor,
            strokeWidth: 3,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 2.h),
          child: Text(
            "Loading...",
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                  // FIX: theme-aware instead of hardcoded black
                  color: Theme.of(context).textColor,
                ),
          ),
        ),
      ],
    );
  }
}
