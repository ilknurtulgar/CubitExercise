import 'package:equatable/equatable.dart';
import 'package:todo_cubit/app/common/enum/sign_status.dart';

class SignUpState extends Equatable {
  final String email;
  final String username;
  final String password;
  final String errorMessage;
  final bool isPasswordVisibile;
  final SignStatus status;

  const SignUpState({
    this.email = '',
    this.username = '',
    this.password = '',
    this.errorMessage = '',

    this.isPasswordVisibile = false,
    this.status = SignStatus.initial,
  });

  SignUpState copyWith({
    String? email,
    String? username,
    String? password,
    String? errorMessage,
    bool? isPasswordVisibile,
    SignStatus? status,
  }) {
    return SignUpState(
      email: email ?? this.email,
      username: username ?? this.username,
      password: password ?? this.password,
      errorMessage: errorMessage ?? this.errorMessage,
      status: status ?? this.status,
      isPasswordVisibile: isPasswordVisibile ?? this.isPasswordVisibile,
    );
  }

  @override
  List<Object?> get props => [
    email,
    username,
    password,
    isPasswordVisibile,
    status,
    errorMessage,
  ];
}
