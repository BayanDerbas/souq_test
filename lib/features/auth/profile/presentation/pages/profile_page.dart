import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/config/theme/app_dimensions.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/di/injections.dart';
import '../../../../../core/routes/app_routes.dart';
import '../../../../../core/widgets/custom_loading.dart';
import '../../domain/usecases/get_all_users_usecase.dart';
import '../cubits/profile_cubit.dart';
import '../widgets/custom_logout_button.dart';
import '../widgets/custom_profile_field.dart';
import '../widgets/custom_profile_header.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ProfileCubit(getIt<GetAllUsersUseCase>())..loadProfile(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<ProfileCubit>();

          return BlocConsumer<ProfileCubit, ProfileState>(
            listenWhen: (previous, current) =>
                current.status == ProfileStatus.loggedOut,
            listener: (context, state) {
              context.go(AppRoutes.login);
            },
            builder: (context, state) {
              final horizontalPadding =
                  AppDimensions.horizontalPadding(context);
              final maxWidth = AppDimensions.maxContentWidth(context);

              return Scaffold(
                backgroundColor: const Color(0xFFF3F0FA),
                body: SafeArea(
                  child: Builder(
                    builder: (context) {
                      if (state.status == ProfileStatus.loading ||
                          state.status == ProfileStatus.initial) {
                        return const Center(child: CustomLoading());
                      }

                      if (state.status == ProfileStatus.failure) {
                        return Center(
                          child: Padding(
                            padding:
                                const EdgeInsets.all(AppDimensions.spaceXL),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.person_off_outlined,
                                    color: AppColors.textMuted, size: 48),
                                const Gap(AppDimensions.spaceM),
                                Text(
                                  state.errorMessage ?? 'حدث خطأ',
                                  style: const TextStyle(
                                      color: AppColors.textMuted),
                                ),
                                const Gap(AppDimensions.spaceL),
                                ElevatedButton(
                                  onPressed: cubit.loadProfile,
                                  child: const Text('إعادة المحاولة'),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      final profile = state.profile!;

                      return LayoutBuilder(
                        builder: (context, constraints) {
                          final contentWidth = maxWidth == double.infinity
                              ? constraints.maxWidth
                              : maxWidth
                                  .clamp(0, constraints.maxWidth)
                                  .toDouble();

                          return SingleChildScrollView(
                            child: Center(
                              child: SizedBox(
                                width: contentWidth,
                                child: Column(
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.fromLTRB(
                                        horizontalPadding,
                                        AppDimensions.spaceL,
                                        horizontalPadding,
                                        AppDimensions.spaceXL,
                                      ),
                                      decoration: const BoxDecoration(
                                        gradient: AppColors.backgroundGradient,
                                        borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(24),
                                          bottomRight: Radius.circular(24),
                                        ),
                                      ),
                                      child: CustomProfileHeader(
                                        name: profile.username,
                                        email: profile.email,
                                        memberSince: profile.memberSince,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.fromLTRB(
                                        horizontalPadding,
                                        AppDimensions.spaceXL,
                                        horizontalPadding,
                                        AppDimensions.spaceXL,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(
                                                AppDimensions.spaceL),
                                            decoration: BoxDecoration(
                                              color: AppColors.white,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      AppDimensions.radiusM),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Colors.black12,
                                                  blurRadius: 10,
                                                  offset: Offset(0, 4),
                                                ),
                                              ],
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                const Text(
                                                  'بيانات الحساب',
                                                  style: TextStyle(
                                                    color: AppColors.textDark,
                                                    fontSize:
                                                        AppDimensions.fontL,
                                                    fontWeight:
                                                        FontWeight.w800,
                                                  ),
                                                ),
                                                const Gap(
                                                    AppDimensions.spaceL),
                                                CustomProfileField(
                                                  label: 'الاسم الكامل',
                                                  value: profile.name,
                                                  icon: Icons
                                                      .person_outline_rounded,
                                                ),
                                                const Gap(
                                                    AppDimensions.spaceL),
                                                CustomProfileField(
                                                  label: 'البريد الإلكتروني',
                                                  value: profile.email,
                                                  icon: Icons
                                                      .mail_outline_rounded,
                                                ),
                                                const Gap(
                                                    AppDimensions.spaceL),
                                                CustomProfileField(
                                                  label: 'كلمة المرور',
                                                  value: profile.password,
                                                  icon: Icons
                                                      .lock_outline_rounded,
                                                  // obscureText: true,
                                                ),
                                                if (profile.phone !=
                                                        null &&
                                                    profile
                                                        .phone!.isNotEmpty) ...[
                                                  const Gap(
                                                      AppDimensions.spaceL),
                                                  CustomProfileField(
                                                    label: 'رقم الهاتف',
                                                    value: profile.phone!,
                                                    icon: Icons
                                                        .phone_outlined,
                                                  ),
                                                ],
                                              ],
                                            ),
                                          ),
                                          const Gap(AppDimensions.spaceXL),
                                          CustomLogoutButton(
                                            isLoading: state.status ==
                                                ProfileStatus.loading,
                                            onTap: cubit.logout,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}