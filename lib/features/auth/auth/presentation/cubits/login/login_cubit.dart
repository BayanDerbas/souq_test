import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/login/usecases/login_usecase.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;

  LoginCubit(this.loginUseCase) : super(LoginState.initial());

  void nameChanged(String value) {
    emit(state.clearedErrors(name: value, status: LoginStatus.initial));
  }

  void passwordChanged(String value) {
    emit(state.clearedErrors(password: value, status: LoginStatus.initial));
  }

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  Future<void> submit() async {
    final name = state.name.trim();
    final password = state.password.trim();

    String? nameError;
    String? passwordError;

    if (name.isEmpty) {
      nameError = 'الاسم مطلوب';
    }

    if (password.isEmpty) {
      passwordError = 'كلمة السر مطلوبة';
    }

    if (nameError != null || passwordError != null) {
      emit(LoginState(
        name: state.name,
        password: state.password,
        isPasswordVisible: state.isPasswordVisible,
        status: LoginStatus.failure,
        nameError: nameError,
        passwordError: passwordError,
        serverErrorMessage: null,
      ));
      return;
    }

    emit(state.clearedErrors(status: LoginStatus.loading));

    final result = await loginUseCase(username: name, password: password);

    result.fold(
      (failure) => emit(LoginState(
        name: state.name,
        password: state.password,
        isPasswordVisible: state.isPasswordVisible,
        status: LoginStatus.failure,
        serverErrorMessage: failure.message,
      )),
      (_) => emit(state.copyWith(status: LoginStatus.success)),
    );
  }
}