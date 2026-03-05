import 'package:todo_cubit/app/features/data/models/user_model.dart';

import '../../../../../core/result/result.dart';

abstract class AuthRepository {
  Future<Result<UserModel>> signIn(String email, String password);
  Future<Result<UserModel>> signUp(
    String email,
    String username,
    String password,
  );
  Future<Result<void>> signOut();
  Future<Result<void>> sendPasswordResetEmail(String email);
  Future<Result<void>> sendEmailVerification();
  Future<Result<UserModel?>> getUserData(String uid);
  Future<Result<void>> updateDarkMode(bool isDark);
}
