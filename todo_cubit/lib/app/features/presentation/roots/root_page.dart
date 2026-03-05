import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../common/enum/auth_status.dart';
import '../auth/cubit/auth_cubit.dart';
import '../auth/views/sign_in_view.dart';
import '../home/view/home_view.dart';

class RotePage extends StatelessWidget {
  const RotePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthStatus>(
      builder: (context, status) {
        switch (status) {
          case AuthStatus.authenticated:
            return const HomeView();
          case AuthStatus.unauthenticated:
            return const SignInView();
        }
      },
    );
  }
}
