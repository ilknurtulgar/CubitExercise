import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/common/enum/sign_status.dart';
import 'package:todo_cubit/app/features/data/repositories/auth/auth_repository.dart';

import '../../../../common/constants/app_strings.dart';
import 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  final AuthRepository repository;

  SignInCubit(this.repository) : super(const SignInState());

  void emailChanged(String value) => emit(state.copyWith(email: value));
  void passwordChanged(String value) => emit(state.copyWith(password: value));

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisibile: !state.isPasswordVisibile));

  }

  Future<void> signIn() async {
    if (state.email.isEmpty || state.password.isEmpty) {
      emit(
        state.copyWith(
          status: SignStatus.error,
          errorMessage: AppStrings.fillTheForm,
        ),
      );
      return;
    }

    if (state.status == SignStatus.loading) return;
    emit(state.copyWith(status: SignStatus.loading));

    final result = await repository.signIn(state.email, state.password);

    if (result.success) {
      final user = FirebaseAuth.instance.currentUser;
  
      if (user != null && !user.emailVerified) {
        emit(
          state.copyWith(
            status: SignStatus.needEmailVerification,
            errorMessage: AppStrings.verifiyInfo,
          ),
        );
        await repository.signOut();
        return;
      }

      emit(state.copyWith(status: SignStatus.success));
    } else {
      emit(
        state.copyWith(status: SignStatus.error, errorMessage: result.message),
      );
    }
  }

  Future<void> resetPassword(String email) async {
    if (state.email.isEmpty) {
      emit(
        state.copyWith(
          errorMessage: AppStrings.emptyEmail,
          status: SignStatus.error,
        ),
      );
      return;
    }

    if (state.status == SignStatus.loading) return;
    emit(state.copyWith(status: SignStatus.loading));

    final result = await repository.sendPasswordResetEmail(email);
    if(result.success){
      emit(state.copyWith(status: SignStatus.resetPasswordSuccess, errorMessage: AppStrings.resetPasswordInfo));
    }else {
      emit(state.copyWith(status: SignStatus.error, errorMessage: result.message));
    }
  }
}
