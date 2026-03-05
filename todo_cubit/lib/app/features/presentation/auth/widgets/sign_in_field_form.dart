import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/common/widgets/textfields/app_textfield.dart';
import 'package:todo_cubit/app/features/presentation/auth/cubit/sign_in_cubit.dart';

import '../../../../../core/widgets/responsive_gap.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../../../../common/widgets/textstyles/app_text.dart';

class SignInFieldForm extends StatefulWidget {
  const SignInFieldForm({super.key});

  @override
  State<SignInFieldForm> createState() => _SignInFieldFormState();
}

class _SignInFieldFormState extends State<SignInFieldForm> {
  @override
  Widget build(BuildContext context) {
    final signInCubit = context.read<SignInCubit>();
    final isVisible = context.select((SignInCubit c) => c.state.isPasswordVisibile);

    return Column(
      children: [
        AppTextfield(
          hintText: AppStrings.email,
          onChanged: context.read<SignInCubit>().emailChanged,
        ),
        ResponsiveGap(15),
        AppTextfield(
          hintText: AppStrings.password,
          isPassword: !isVisible,
          suffixIcon: IconButton(
            onPressed: () {
              context.read<SignInCubit>().togglePasswordVisibility();
            },
            icon: isVisible
                ? Icon(Icons.visibility)
                : Icon(Icons.visibility_off),
          ),
          onChanged: context.read<SignInCubit>().passwordChanged,
        ),
        TextButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: AppText.title(AppStrings.resetPassword, AppColors.black),
                content: AppTextfield(
                  hintText: AppStrings.email,
                  onChanged: signInCubit.emailChanged,
                ),

                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    child: AppText.body(AppStrings.cancel, AppColors.red),
                  ),

                  TextButton(
                    onPressed: () async {
                      await signInCubit.resetPassword(signInCubit.state.email);

                      if (context.mounted) {
                        Navigator.pop(context);
                      }
                    },

                    child: AppText.body(AppStrings.send, AppColors.purple),
                  ),
                ],
              ),
            );
          },

          child: AppText.body(AppStrings.forgotPassword, AppColors.purple),
        ),
      ],
    );
  }
}
