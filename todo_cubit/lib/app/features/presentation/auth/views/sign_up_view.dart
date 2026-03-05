import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/common/enum/sign_status.dart';
import 'package:todo_cubit/app/common/widgets/dialogs/info_alert_diaolog.dart';
import 'package:todo_cubit/app/common/widgets/loading/loading_overlay.dart';
import 'package:todo_cubit/app/features/presentation/auth/cubit/auth_cubit.dart';
import 'package:todo_cubit/app/features/presentation/auth/cubit/sign_up_cubit.dart';
import 'package:todo_cubit/app/features/presentation/auth/cubit/sign_up_state.dart';

import '../widgets/sign_up_body.dart';
import 'sign_in_view.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: BlocConsumer<SignUpCubit, SignUpState>(
        listener: (context, state) {
          if (state.status == SignStatus.error) {
            InfoAlertDiaolog.show(context, state.errorMessage);
          }
          if (state.status == SignStatus.success) {
            context.read<AuthCubit>().checkAuth();
            Navigator.of(context).popUntil((route) => route.isFirst);
          }
          if (state.status == SignStatus.needEmailVerification) {
            InfoAlertDiaolog.show(context,state.errorMessage).then((_) {
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const SignInView()),
                );
              }
            });
          }
        },
        buildWhen: (previous, current) => previous.status != current.status,
        listenWhen: (previous, current) {
          return previous.status != current.status;
        },
        builder: (context, state) {
          if (state.status == SignStatus.loading) {
            return const LoadingOverlay();
          }
          return Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: SignUpBody(),
          );
        },
      ),
    );
  }
}
