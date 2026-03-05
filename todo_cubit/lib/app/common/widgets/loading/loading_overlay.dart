import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:todo_cubit/app/common/constants/app_colors.dart';
import 'package:todo_cubit/app/common/constants/app_strings.dart';

class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.loadingBackgroundColor,
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: LottieBuilder.asset(
          AppStrings.animationPath,
          width: 300,
          height: 300,
        ),
      ),
    );
  }
}
