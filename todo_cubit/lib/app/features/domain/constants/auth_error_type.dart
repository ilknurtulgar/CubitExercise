import 'package:todo_cubit/app/common/constants/app_strings.dart';

enum AuthErrorType {
  emailInUse,
  wrongPassword,
  invalidEmail,
  networkFailed,
  userNotFound,
  unknown;

  static AuthErrorType fromCode(String code) {
    switch (code) {
      case 'email-already-in-use':
        return AuthErrorType.emailInUse;
      case 'user-not-found':
        return AuthErrorType.userNotFound;
      case 'invalid-password':
        return AuthErrorType.wrongPassword;
      case 'invalid-email':
        return AuthErrorType.invalidEmail;
      case 'network-request-failed':
        return AuthErrorType.networkFailed;
      default:
        return AuthErrorType.unknown;
    }
  }
}

extension AuthErrorTypeExtension on AuthErrorType {
  String get message {
    switch (this) {
      case AuthErrorType.emailInUse:
        return AppStrings.emailInUseError;
      case AuthErrorType.userNotFound:
        return AppStrings.userNotFoundError;
      case AuthErrorType.wrongPassword:
        return AppStrings.wrongPassword;
      case AuthErrorType.invalidEmail:
        return AppStrings.invalidEmailError;
      case AuthErrorType.networkFailed:
        return AppStrings.networkRequestFailed;
      case AuthErrorType.unknown:
        return AppStrings.unknownError;
    }
  }
}
