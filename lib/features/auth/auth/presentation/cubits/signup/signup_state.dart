part of 'signup_cubit.dart';

enum SignupStatus { initial, loading, success, failure }

class SignupState extends Equatable {
  final String name;
  final String email;
  final String password;
  final bool isPasswordVisible;
  final SignupStatus status;
  final String? nameError;
  final String? emailError;
  final String? passwordError;
  final String? serverErrorMessage;

  const SignupState({
    required this.name,
    required this.email,
    required this.password,
    required this.isPasswordVisible,
    required this.status,
    this.nameError,
    this.emailError,
    this.passwordError,
    this.serverErrorMessage,
  });

  factory SignupState.initial() => const SignupState(
        name: '',
        email: '',
        password: '',
        isPasswordVisible: false,
        status: SignupStatus.initial,
      );

  bool get isLoading => status == SignupStatus.loading;

  SignupState clearedErrors({
    String? name,
    String? email,
    String? password,
    bool? isPasswordVisible,
    SignupStatus? status,
  }) {
    return SignupState(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      status: status ?? this.status,
      nameError: null,
      emailError: null,
      passwordError: null,
      serverErrorMessage: null,
    );
  }

  SignupState copyWith({
    String? name,
    String? email,
    String? password,
    bool? isPasswordVisible,
    SignupStatus? status,
    String? serverErrorMessage,
  }) {
    return SignupState(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      status: status ?? this.status,
      nameError: nameError,
      emailError: emailError,
      passwordError: passwordError,
      serverErrorMessage: serverErrorMessage,
    );
  }

  @override
  List<Object?> get props => [
        name,
        email,
        password,
        isPasswordVisible,
        status,
        nameError,
        emailError,
        passwordError,
        serverErrorMessage,
      ];
}