import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/features/presentation/auth/widgets/auth_column_button.dart';

import '../../../../../core/widgets/responsive_gap.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/textstyles/app_text.dart';
import '../cubit/sign_up_cubit.dart';
import '../views/sign_in_view.dart';
import 'sign_up_field_form.dart';

class SignUpBody extends StatelessWidget {
  const SignUpBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppText.header(AppStrings.signUp, AppColors.textColor),
        ResponsiveGap(50),
        SignUpFieldForm(),
        ResponsiveGap(30),
        AuthColumnButton(
          primaryButtonText: AppStrings.signUp,
          secondaryButtonText: AppStrings.signIn,
          onPrimaryPressed: () {
            context.read<SignUpCubit>().signUp();
          },
          onSecondaryPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignInView()),
            );
          },
        ),
      ],
    );
  }
}
