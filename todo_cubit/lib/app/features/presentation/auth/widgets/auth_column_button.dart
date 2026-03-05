import 'package:flutter/material.dart';

import '../../../../../core/widgets/responsive_gap.dart';
import '../../../../common/widgets/buttons/app_button.dart';

class AuthColumnButton extends StatelessWidget {
  final String primaryButtonText;
  final String secondaryButtonText;
  final VoidCallback onPrimaryPressed;
  final VoidCallback onSecondaryPressed;
  const AuthColumnButton({
    super.key,
    required this.primaryButtonText,
    required this.secondaryButtonText,
    required this.onPrimaryPressed,
    required this.onSecondaryPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppButton(
          onPressed: onPrimaryPressed,
          isEnable: true,
          buttonText: primaryButtonText,
        ),
        ResponsiveGap(15),
        Divider(height: 1, indent: 10),
        ResponsiveGap(15),
        AppButton(
          onPressed: onSecondaryPressed,
          isEnable: false,
          buttonText: secondaryButtonText,
        ),
      ],
    );
  }
}
