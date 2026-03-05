import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../textstyles/app_text.dart';

class AppButton extends StatelessWidget {
  final void Function()? onPressed;
  final bool isEnable;
  final String buttonText;

  const AppButton({
    super.key,
    required this.onPressed,
    required this.isEnable,
    required this.buttonText,
  });
  @override
  Widget build(Object context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        maximumSize: Size(250, 50),
        minimumSize: Size(200, 50),
        backgroundColor: isEnable ? AppColors.purple : AppColors.white,
      ),
      child: AppText.body(
        buttonText,
        isEnable ? AppColors.white : AppColors.purple,
      ),
    );
  }
}
