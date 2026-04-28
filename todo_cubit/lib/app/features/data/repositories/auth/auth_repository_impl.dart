import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_cubit/app/common/constants/app_strings.dart';
import 'package:todo_cubit/app/features/domain/constants/auth_error_type.dart';
import 'package:todo_cubit/app/features/data/datasources/auth_datasource.dart';
import 'package:todo_cubit/app/features/data/models/user_model.dart';
import 'package:todo_cubit/app/features/data/repositories/auth/auth_repository.dart';
import 'package:todo_cubit/core/result/result.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDatasource _authDatasource;

  AuthRepositoryImpl(this._authDatasource);

  @override
  Future<Result<void>> sendPasswordResetEmail(String email) async {
    try {
      _authDatasource.sendPasswordResetEmail(email);
      return Result.success(data: null);
    } catch (e) {
      return Result.error(e.toString());
    }
  }

  @override
  Future<Result<UserModel>> signIn(String email, String password) async {
    try {
      final credential = await _authDatasource.signIn(email, password);

      final user = UserModel(
        id: credential.user!.uid,
        username: credential.user?.displayName ?? "Unknown",
        email: email,
      );
      return Result.success(data: user);
    } on FirebaseException catch (e) {
      return Result.error(_handleAuthException(e));
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      await _authDatasource.signOut();
      return Result.success(data: null);
    } catch (e) {
      return Result.error(e.toString());
    }
  }

  @override
  Future<Result<UserModel>> signUp(
    String email,
    String username,
    String password,
  ) async {
    try {
      final user = await _authDatasource.signUp(
        email: email,
        username: username,
        password: password,
      );
      return Result.success(data: user);
    } on FirebaseException catch (e) {
      debugPrint(_handleAuthException(e));
      return Result.error(_handleAuthException(e));
    } catch (e) {
      debugPrint(AppStrings.unknownError);
      return Result.error(AppStrings.unknownError);
    }
  }

  String _handleAuthException(FirebaseException exception) {
    final errorType = AuthErrorType.fromCode(exception.code);
    return errorType.message;
  }

  @override
  Future<Result<void>> sendEmailVerification() async {
    try {
      await _authDatasource.sendEmailVerification();
      return Result.success(data: null);
    } catch (e) {
      return Result.error(e.toString());
    }
  }

  @override
  Future<Result<UserModel?>> getUserData(String uid) async {
    try {
      final data = await _authDatasource.getUserData(uid);
      if (data != null) {
        return Result.success(data: UserModel.fromMap(data), message: "successim");
      }

      return Result.error(AppStrings.noUserInfo);
    } catch (e) {
      return Result.error(e.toString());
    }
  }

  @override
  Future<Result<void>> updateDarkMode(bool isDark) async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        await _authDatasource.updateDarkMode(currentUser.uid, isDark);
        return Result.success(data: null);
      }
      return Result.error(AppStrings.noUserInfo);
    } catch (e) {
      return Result.error(e.toString());
    }
  }
}
