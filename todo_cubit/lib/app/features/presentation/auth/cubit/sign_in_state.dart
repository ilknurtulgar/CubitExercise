import 'package:equatable/equatable.dart';
import 'package:todo_cubit/app/common/enum/sign_status.dart';

class SignInState extends Equatable {
  final String email;
  final String password;
  final String errorMessage;
  final bool isPasswordVisibile;
  final SignStatus status;

  const SignInState({
    this.email = '',
    this.password = '',
    this.errorMessage = '',
    this.isPasswordVisibile = false,
    this.status = SignStatus.initial,
  });

  SignInState copyWith({
    String? email,
    String? password,
    String? errorMessage,
    bool? isPasswordVisibile,
    SignStatus? status,
  }) {
    return SignInState(
      email: email ?? this.email,
      password: password ?? this.password,
      errorMessage: errorMessage ?? this.errorMessage,
      isPasswordVisibile: isPasswordVisibile ?? this.isPasswordVisibile,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    email,
    password,
    errorMessage,
    isPasswordVisibile,
    status,
  ];
}
