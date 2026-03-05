import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/features/presentation/settings/cubit/settings_cubit.dart';
import 'package:todo_cubit/app/features/presentation/settings/cubit/settings_state.dart';

import '../../../../../core/widgets/responsive_gap.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../auth/cubit/auth_cubit.dart';
import 'settings_item.dart';

class SettingsBody extends StatelessWidget {
  const SettingsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (BuildContext context, SettingsState state) {
        return Column(
          children: [
            ResponsiveGap(30),
            SettingsItem(
              iconColor: state.isDarkMode ? Colors.white : AppColors.black,
              onTap: () {
                debugPrint("account click");
              },
              text: AppStrings.account,
              textColor: Theme.of(context).colorScheme.onSurface,
              icon: Icons.account_circle_outlined,
            ),
            ResponsiveGap(30),
            SettingsItem(
              textColor: Theme.of(context).colorScheme.onSurface,
              iconColor: Colors.amber,
              onTap: null,
              text: AppStrings.darkMode,
              icon: Icons.light_mode_outlined,
              trailing: Switch(
                value: state.isDarkMode,
                activeTrackColor: AppColors.purple,
                onChanged: (value) {
                  context.read<SettingsCubit>().toggleDarkMode(value);
                },
              ),
            ),
            Spacer(),
        
                SettingsItem(
                textColor: Theme.of(context).colorScheme.onSurface,
                onTap: () {
                  debugPrint("logout click");
                  context.read<AuthCubit>().signOut();
                },
                text: AppStrings.logout,
                icon: Icons.logout,
                iconColor: AppColors.red,
              
                ),
               
            
          ],
        );
      },
    );
  }
}
