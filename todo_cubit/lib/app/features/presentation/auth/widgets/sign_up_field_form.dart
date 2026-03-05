import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/responsive_gap.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/textfields/app_textfield.dart';
import '../cubit/sign_up_cubit.dart';

class SignUpFieldForm extends StatefulWidget {
  const SignUpFieldForm({super.key});

  @override
  State<SignUpFieldForm> createState() => _SignUpFieldFormState();
}

class _SignUpFieldFormState extends State<SignUpFieldForm> {
  @override
  Widget build(BuildContext context) {
    final isVisible = context.select((SignUpCubit c) => c.state.isPasswordVisibile);

    return Column(
      children: [
        AppTextfield(
          hintText: AppStrings.email,
          onChanged: context.read<SignUpCubit>().emailChanged,
        ),
        ResponsiveGap(15),
        AppTextfield(
          hintText: AppStrings.username,
          onChanged: context.read<SignUpCubit>().usernameChanged,
        ),
        ResponsiveGap(15),
        AppTextfield(
          hintText: AppStrings.password,
          isPassword: !isVisible,
          suffixIcon: IconButton(
            onPressed: () {
              context.read<SignUpCubit>().togglePasswordVisibility();
            },
            icon: isVisible
                ? Icon(Icons.visibility)
                : Icon(Icons.visibility_off),
          ),
          onChanged: context.read<SignUpCubit>().passwordChanged,
        ),
      ],
    );
  }
}
