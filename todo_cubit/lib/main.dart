import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/common/constants/provider_list.dart';
import 'package:todo_cubit/app/common/functions/app_functions.dart';

import 'app/common/theme/app_theme.dart';
import 'app/features/presentation/roots/root_page.dart';
import 'app/features/presentation/settings/cubit/settings_cubit.dart';
import 'app/features/presentation/settings/cubit/settings_state.dart';

void main() async {
  await AppFunctions.instance.setUp();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: AppProviders.providers,
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (BuildContext context, SettingsState state) {
          return MaterialApp(
            themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            darkTheme: AppTheme.dark,
            theme: AppTheme.light,
            debugShowCheckedModeBanner: false,
            home: RotePage(),
          );
        },
      ),
    );
  }
}
