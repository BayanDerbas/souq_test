part of 'login_cubit.dart';

enum LoginStatus { initial, loading, success, failure }

class LoginState extends Equatable {
  final String name;
  final String password;
  final bool isPasswordVisible;
  final LoginStatus status;
  final String? nameError;
  final String? passwordError;
  final String? serverErrorMessage;

  const LoginState({
    required this.name,
    required this.password,
    required this.isPasswordVisible,
    required this.status,
    this.nameError,
    this.passwordError,
    this.serverErrorMessage,
  });

  factory LoginState.initial() => const LoginState(
        name: '',
        password: '',
        isPasswordVisible: false,
        status: LoginStatus.initial,
      );

  bool get isLoading => status == LoginStatus.loading;

  LoginState clearedErrors({
    String? name,
    String? password,
    bool? isPasswordVisible,
    LoginStatus? status,
  }) {
    return LoginState(
      name: name ?? this.name,
      password: password ?? this.password,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      status: status ?? this.status,
      nameError: null,
      passwordError: null,
      serverErrorMessage: null,
    );
  }

  LoginState copyWith({
    String? name,
    String? password,
    bool? isPasswordVisible,
    LoginStatus? status,
    String? serverErrorMessage,
  }) {
    return LoginState(
      name: name ?? this.name,
      password: password ?? this.password,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      status: status ?? this.status,
      nameError: nameError,
      passwordError: passwordError,
      serverErrorMessage: serverErrorMessage,
    );
  }

  @override
  List<Object?> get props => [
        name,
        password,
        isPasswordVisible,
        status,
        nameError,
        passwordError,
        serverErrorMessage,
      ];
}