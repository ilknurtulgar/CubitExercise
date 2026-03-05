import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/common/enum/auth_status.dart';
import 'package:todo_cubit/app/features/presentation/auth/views/sign_in_view.dart';
import '../../auth/cubit/auth_cubit.dart';
import '../widgets/settings_app_bar.dart';
import '../widgets/settings_body.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthStatus>(
      listener: (BuildContext context, AuthStatus state) {
        debugPrint(state.name);
        if (state == AuthStatus.unauthenticated) {
          Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const SignInView()),
      (route) => false,
    );
        }
      },
      child: Scaffold(
        appBar: SettingsAppBar(),
        body: Padding(
          padding: const EdgeInsets.only(bottom: 50, left: 15, right: 15),
          child: SettingsBody(),
        ),
      ),
    );
  }
}
