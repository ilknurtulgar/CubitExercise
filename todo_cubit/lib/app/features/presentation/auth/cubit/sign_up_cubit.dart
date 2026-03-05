import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/common/enum/sign_status.dart';
import 'package:todo_cubit/app/features/data/repositories/auth/auth_repository.dart';
import 'package:todo_cubit/app/features/presentation/auth/mixin/form_validator_mixin.dart';

import '../../../../common/constants/app_strings.dart';
import 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> with FormValidatorMixin {
  final AuthRepository repository;

  SignUpCubit(this.repository) : super(const SignUpState());

  void emailChanged(String value) => emit(state.copyWith(email: value));
  void usernameChanged(String value) => emit(state.copyWith(username: value));
  void passwordChanged(String value) => emit(state.copyWith(password: value));

  Future<void> signUp() async {
    if (state.email.isEmpty ||
        state.username.isEmpty ||
        state.password.isEmpty) {
      emit(
        state.copyWith(
          status: SignStatus.error,
          errorMessage: AppStrings.fillTheForm,
        ),
      );
      return;
    }

    if (!isEmailValid(state.email)) {
      emit(
        state.copyWith(
          status: SignStatus.error,
          errorMessage: AppStrings.fillTheEmail,
        ),
      );

      return;
    }

    if (state.password.length < 6) {
      emit(
        state.copyWith(
          status: SignStatus.error,
          errorMessage: AppStrings.fillThePassword,
        ),
      );
      return;
    }

    if (state.status == SignStatus.loading) {
      return;
    }

    emit(state.copyWith(status: SignStatus.loading, errorMessage: ''));

    final result = await repository.signUp(
      state.email,
      state.username,
      state.password,
    );
    debugPrint("Repository'den cevap geldi: ${result.success}");
    if (result.success) {
      await repository.sendEmailVerification();
      emit(state.copyWith(status: SignStatus.needEmailVerification, errorMessage:  AppStrings.emailVerified));
    } else {
      emit(
        state.copyWith(status: SignStatus.error, errorMessage: result.message),
      );
    }
  }

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisibile: !state.isPasswordVisibile));
  }
}
