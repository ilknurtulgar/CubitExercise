import 'package:flutter/material.dart';

import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/textstyles/app_text.dart';

class SettingsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SettingsAppBar({super.key});
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: AppText.title(
        AppStrings.settings,
        Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
