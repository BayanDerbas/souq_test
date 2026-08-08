import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/signup/usecases/signup_usecase.dart';

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final SignupUseCase signupUseCase;

  SignupCubit(this.signupUseCase) : super(SignupState.initial());

  void nameChanged(String value) {
    emit(state.clearedErrors(name: value, status: SignupStatus.initial));
  }

  void emailChanged(String value) {
    emit(state.clearedErrors(email: value, status: SignupStatus.initial));
  }

  void passwordChanged(String value) {
    emit(state.clearedErrors(password: value, status: SignupStatus.initial));
  }

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  Future<void> submit() async {
    final name = state.name.trim();
    final email = state.email.trim();
    final password = state.password.trim();

    String? nameError;
    String? emailError;
    String? passwordError;

    if (name.isEmpty) {
      nameError = 'الاسم مطلوب';
    }

    if (email.isEmpty) {
      emailError = 'البريد الإلكتروني مطلوب';
    } else {
      final emailRegex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,4}$');
      if (!emailRegex.hasMatch(email)) {
        emailError = 'صيغة البريد الإلكتروني غير صحيحة';
      }
    }

    if (password.isEmpty) {
      passwordError = 'كلمة السر مطلوبة';
    } else if (password.length < 6) {
      passwordError = 'كلمة السر يجب أن تكون 6 أحرف على الأقل';
    }

    if (nameError != null || emailError != null || passwordError != null) {
      emit(SignupState(
        name: state.name,
        email: state.email,
        password: state.password,
        isPasswordVisible: state.isPasswordVisible,
        status: SignupStatus.failure,
        nameError: nameError,
        emailError: emailError,
        passwordError: passwordError,
        serverErrorMessage: null,
      ));
      return;
    }

    emit(state.clearedErrors(status: SignupStatus.loading));

    final result = await signupUseCase(
      username: name,
      email: email,
      password: password,
    );

    result.fold(
      (failure) => emit(SignupState(
        name: state.name,
        email: state.email,
        password: state.password,
        isPasswordVisible: state.isPasswordVisible,
        status: SignupStatus.failure,
        serverErrorMessage: failure.message,
      )),
      (_) => emit(state.copyWith(status: SignupStatus.success)),
    );
  }
}