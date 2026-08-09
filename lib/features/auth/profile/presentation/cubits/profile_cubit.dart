import 'dart:developer';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/utils/helper/date_helper.dart';
import '../../../../../core/utils/storage/secure_storage.dart';
import '../../../../../core/utils/storage/shared_pref.dart';
import '../../data/models/profile_view_model.dart';
import '../../domain/usecases/get_all_users_usecase.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetAllUsersUseCase getAllUsersUseCase;

  ProfileCubit(this.getAllUsersUseCase) : super(ProfileState.initial());

  Future<void> loadProfile() async {
    emit(state.copyWith(status: ProfileStatus.loading));

    final session = await SharedPref.getLoginSession();

    if (session == null) {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: 'لا توجد بيانات حساب محفوظة',
        ),
      );
      return;
    }

    if (session.isLocalAccount) {
      final localProfile = await SharedPref.getUserProfile();

      if (localProfile == null) {
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: 'لا توجد بيانات حساب محفوظة',
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          status: ProfileStatus.loaded,
          profile: ProfileViewModel(
            name: localProfile.username,
            username: localProfile.username,
            email: localProfile.email,
            password: localProfile.password,
            memberSince: arabicMemberSince(localProfile.joinedAt),
          ),
        ),
      );
      return;
    }

    final result = await getAllUsersUseCase();

    result.fold(
      (failure) {
        log(
          'ProfileCubit.loadProfile failed: ${failure.message}',
          name: 'ProfileCubit',
        );
        emit(
          state.copyWith(
            status: ProfileStatus.failure,
            errorMessage: 'تعذر تحميل بيانات الحساب، حاول مرة أخرى',
          ),
        );
      },
      (users) {
        final matches = users
            .where((u) => u.username == session.username)
            .toList();
        final user = matches.isNotEmpty ? matches.first : null;

        if (user == null) {
          emit(
            state.copyWith(
              status: ProfileStatus.failure,
              errorMessage: 'تعذر العثور على بيانات هذا الحساب',
            ),
          );
          return;
        }

        final fullName = [
          user.firstname,
          user.lastname,
        ].where((e) => e != null && e.trim().isNotEmpty).join(' ');

        emit(
          state.copyWith(
            status: ProfileStatus.loaded,
            profile: ProfileViewModel(
              name: fullName.isNotEmpty
                  ? fullName
                  : (user.username ?? session.username),
              username: user.username ?? session.username,
              email: user.email ?? '',
              password: user.password ?? '',
              phone: user.phone,
            ),
          ),
        );
      },
    );
  }

  Future<void> logout() async {
    emit(state.copyWith(status: ProfileStatus.loading));
    await SecureStorage.deleteToken();
    await SharedPref.clearLoginSession();
    emit(state.copyWith(status: ProfileStatus.loggedOut));
  }
}
