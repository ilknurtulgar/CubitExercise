import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/presentation/auth/cubit/auth_cubit.dart';
import '../../features/presentation/auth/cubit/sign_in_cubit.dart';
import '../../features/presentation/auth/cubit/sign_up_cubit.dart';
import '../../features/presentation/home/cubit/home_cubit.dart';
import '../../features/presentation/settings/cubit/settings_cubit.dart';
import '../functions/app_functions.dart';

class AppProviders {
  AppProviders._();

  static List<BlocProvider> get providers => [
    BlocProvider<SignUpCubit>(
      create: (context) => SignUpCubit(AppFunctions.instance.authRepository),
    ),
    BlocProvider<SignInCubit>(
      create: (context) => SignInCubit(AppFunctions.instance.authRepository),
    ),
    BlocProvider<AuthCubit>(
      create: (context) =>
          AuthCubit(AppFunctions.instance.authRepository)..checkAuth(),
    ),
    BlocProvider<HomeCubit>(
      create: (context) => HomeCubit(
        AppFunctions.instance.authRepository,
        AppFunctions.instance.todoRepository,
      ),
    ),
    BlocProvider<SettingsCubit>(
      create: (context) => SettingsCubit(AppFunctions.instance.authRepository),
    ),
  ];
}
