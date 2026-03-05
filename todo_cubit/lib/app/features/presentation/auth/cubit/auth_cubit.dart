import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/enum/auth_status.dart';
import '../../../data/repositories/auth/auth_repository.dart';

class AuthCubit extends Cubit<AuthStatus> {
  final AuthRepository _authRepository;

  AuthCubit(this._authRepository) : super(AuthStatus.unauthenticated);

  void checkAuth() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null && user.emailVerified) {
      emit(AuthStatus.authenticated);
    } else {
      emit(AuthStatus.unauthenticated);
    }
  }

  Future<void> signOut() async {
    final result = await _authRepository.signOut();
    if (result.success) {
      emit(AuthStatus.unauthenticated);
      debugPrint("true");
    } else {
      emit(AuthStatus.authenticated);
      debugPrint("error: ${result.message}");
    }
  }
}
