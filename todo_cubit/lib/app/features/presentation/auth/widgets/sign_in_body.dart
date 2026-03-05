import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/responsive_gap.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/textstyles/app_text.dart';
import '../cubit/sign_in_cubit.dart';
import '../views/sign_up_view.dart';
import 'auth_column_button.dart';
import 'sign_in_field_form.dart';

class SignInBody extends StatelessWidget {
  const SignInBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppText.header(AppStrings.signIn, AppColors.purple),
        ResponsiveGap(50),
        SignInFieldForm(),
        ResponsiveGap(30),
        AuthColumnButton(
          primaryButtonText: AppStrings.signIn,
          secondaryButtonText: AppStrings.signUp,
          onPrimaryPressed: () {
            context.read<SignInCubit>().signIn();
          },
          onSecondaryPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignUpView()),
            );
          },
        ),
      ],
    );
  }
}
