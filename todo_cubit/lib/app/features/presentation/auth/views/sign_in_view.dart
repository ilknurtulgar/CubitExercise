import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/features/presentation/auth/cubit/auth_cubit.dart';
import 'package:todo_cubit/app/features/presentation/auth/cubit/sign_in_cubit.dart';


import '../../../../common/enum/sign_status.dart';
import '../../../../common/widgets/dialogs/info_alert_diaolog.dart';
import '../../../../common/widgets/loading/loading_overlay.dart';
import '../../home/view/home_view.dart';
import '../cubit/sign_in_state.dart';
import '../widgets/sign_in_body.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: BlocConsumer<SignInCubit, SignInState>(
        listener: (context, state) {
          if (state.status == SignStatus.error) {
            InfoAlertDiaolog.show(context, state.errorMessage);
          }
          if (state.status == SignStatus.success) {
               context.read<AuthCubit>().checkAuth();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeView()),
                  );
          }
          if (state.status == SignStatus.needEmailVerification) {
            debugPrint(state.errorMessage);
            InfoAlertDiaolog.show(context, state.errorMessage);
          }

          if (state.status == SignStatus.resetPasswordSuccess) {
            InfoAlertDiaolog.show(context, state.errorMessage);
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
            child: SignInBody(),
          );
        },
      ),
    );
  }
}
