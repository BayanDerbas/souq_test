part of 'profile_cubit.dart';

enum ProfileStatus { initial, loading, loaded, failure, loggedOut }

class ProfileState extends Equatable {
  final ProfileStatus status;
  final ProfileViewModel? profile;
  final String? errorMessage;

  const ProfileState({
    this.status = ProfileStatus.initial,
    this.profile,
    this.errorMessage,
  });

  factory ProfileState.initial() => const ProfileState();

  ProfileState copyWith({
    ProfileStatus? status,
    ProfileViewModel? profile,
    String? errorMessage,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, profile, errorMessage];
}