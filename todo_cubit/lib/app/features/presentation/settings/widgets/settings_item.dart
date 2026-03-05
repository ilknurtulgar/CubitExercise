import 'package:flutter/material.dart';
import 'package:todo_cubit/app/common/widgets/textstyles/app_text.dart';
import 'package:todo_cubit/core/widgets/responsive_gap.dart';

class SettingsItem extends StatelessWidget {
  final void Function()? onTap;
  final IconData? icon;
  final String text;
  final Widget? trailing;
  final Color iconColor;
  final Color textColor;
  const SettingsItem({
    super.key,
    required this.onTap,
    required this.text,
    this.trailing,
    required this.textColor,
    required this.iconColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        height: MediaQuery.of(context).size.height * 0.085,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: iconColor),
            ResponsiveGap(5),
            AppText.body(text, textColor),
            Spacer(),
            trailing ?? SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
