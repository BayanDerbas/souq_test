// auth_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/config/theme/app_dimensions.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/di/injections.dart';
import '../../../../../core/routes/app_routes.dart';
import '../../../../../core/widgets/custom_gradient_button.dart';
import '../../../../../core/widgets/custom_text_field.dart';
import '../../domain/signup/usecases/signup_usecase.dart';
import '../cubits/signup/signup_cubit.dart';
import '../../domain/login/usecases/login_usecase.dart';
import '../cubits/login/login_cubit.dart';
import '../widgets/custom_brand_header.dart';
import '../widgets/custom_auth_tab_switcher.dart';
import '../widgets/custom_password_field.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool _isLoginSelected = true;

  void _switchTo(bool isLogin) {
    if (isLogin == _isLoginSelected) return;
    setState(() => _isLoginSelected = isLogin);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxWidth =
                  AppDimensions.maxContentWidth(context) == double.infinity
                  ? constraints.maxWidth
                  : AppDimensions.maxContentWidth(
                      context,
                    ).clamp(0, constraints.maxWidth).toDouble();
              final horizontalPadding = constraints.maxWidth > maxWidth
                  ? (constraints.maxWidth - maxWidth) / 2 +
                        AppDimensions.spaceXL
                  : AppDimensions.horizontalPadding(context);
              final cardPadding = AppDimensions.adaptive<double>(
                context,
                mobile: AppDimensions.spaceXL,
                tablet: AppDimensions.spaceXXL,
              );

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: AppDimensions.spaceXL,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - AppDimensions.spaceXXXL,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 260),
                        child: CustomBrandHeader(
                          key: ValueKey(_isLoginSelected),
                          title: 'سوق',
                          subtitle: _isLoginSelected
                              ? 'تسؤق بأسلوب مختلف'
                              : 'أنشئ حسابك وابدأ التسوق',
                        ),
                      ),
                      const Gap(AppDimensions.spaceXXL),
                      Container(
                        width: maxWidth,
                        padding: EdgeInsets.all(cardPadding),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(AppDimensions.radiusXL),
                            topRight: Radius.circular(AppDimensions.radiusXL),
                            bottomLeft: Radius.circular(AppDimensions.radiusL),
                            bottomRight: Radius.circular(AppDimensions.radiusL),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
                              blurRadius: 24,
                              offset: const Offset(0, -6),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CustomAuthTabSwitcher(
                              firstLabel: 'تسجيل الدخول',
                              secondLabel: 'حساب جديد',
                              isFirstSelected: _isLoginSelected,
                              onChanged: _switchTo,
                            ),
                            const Gap(AppDimensions.spaceXL),
                            AnimatedSize(
                              duration: const Duration(milliseconds: 260),
                              curve: Curves.easeOutCubic,
                              alignment: Alignment.topCenter,
                              child: ClipRect(
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 260),
                                  switchInCurve: Curves.easeOut,
                                  switchOutCurve: Curves.easeIn,
                                  transitionBuilder: (child, animation) {
                                    final isEntering =
                                        child.key == ValueKey(_isLoginSelected);
                                    final beginOffset = isEntering
                                        ? (_isLoginSelected
                                              ? const Offset(0.25, 0)
                                              : const Offset(-0.25, 0))
                                        : Offset.zero;
                                    return SlideTransition(
                                      position: Tween<Offset>(
                                        begin: beginOffset,
                                        end: Offset.zero,
                                      ).animate(animation),
                                      child: FadeTransition(
                                        opacity: animation,
                                        child: child,
                                      ),
                                    );
                                  },
                                  layoutBuilder:
                                      (currentChild, previousChildren) {
                                        return Stack(
                                          alignment: Alignment.topCenter,
                                          children: [
                                            ...previousChildren,
                                            if (currentChild != null)
                                              currentChild,
                                          ],
                                        );
                                      },
                                  child: _isLoginSelected
                                      ? const _LoginForm(key: ValueKey(true))
                                      : const _SignupForm(key: ValueKey(false)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(getIt<LoginUseCase>()),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state.status == LoginStatus.success) {
            context.go(AppRoutes.home);
          }
        },
        builder: (context, state) {
          final cubit = context.read<LoginCubit>();
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                hintText: 'الاسم',
                icon: Icons.person_outline_rounded,
                keyboardType: TextInputType.text,
                errorText: state.nameError,
                onChanged: cubit.nameChanged,
              ),
              const Gap(AppDimensions.spaceL),
              CustomPasswordField(
                hintText: 'كلمة المرور',
                obscureText: !state.isPasswordVisible,
                errorText: state.passwordError,
                onToggleVisibility: cubit.togglePasswordVisibility,
                onChanged: cubit.passwordChanged,
              ),
              if (state.serverErrorMessage != null) ...[
                const Gap(AppDimensions.spaceM),
                _ServerErrorBanner(message: state.serverErrorMessage!),
              ],
              const Gap(AppDimensions.spaceXL),
              CustomGradientButton(
                label: 'دخول',
                isLoading: state.isLoading,
                onPressed: cubit.submit,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SignupForm extends StatelessWidget {
  const _SignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignupCubit(getIt<SignupUseCase>()),
      child: BlocConsumer<SignupCubit, SignupState>(
        listener: (context, state) {
          if (state.status == SignupStatus.success) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                const SnackBar(
                  content: Text(
                    'تم إنشاء الحساب بنجاح، يمكنك تسجيل الدخول الآن',
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.right,
                  ),
                  backgroundColor: AppColors.primaryPurple,
                  behavior: SnackBarBehavior.floating,
                ),
              );

            final authState = context.findAncestorStateOfType<_AuthPageState>();
            authState?._switchTo(true);
          }
        },
        builder: (context, state) {
          final cubit = context.read<SignupCubit>();
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                hintText: 'الاسم',
                icon: Icons.person_outline_rounded,
                keyboardType: TextInputType.name,
                errorText: state.nameError,
                onChanged: cubit.nameChanged,
              ),
              const Gap(AppDimensions.spaceL),
              CustomTextField(
                hintText: 'البريد الإلكتروني',
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
                errorText: state.emailError,
                onChanged: cubit.emailChanged,
              ),
              const Gap(AppDimensions.spaceL),
              CustomPasswordField(
                hintText: 'كلمة المرور',
                obscureText: !state.isPasswordVisible,
                errorText: state.passwordError,
                onToggleVisibility: cubit.togglePasswordVisibility,
                onChanged: cubit.passwordChanged,
              ),
              if (state.serverErrorMessage != null) ...[
                const Gap(AppDimensions.spaceM),
                _ServerErrorBanner(message: state.serverErrorMessage!),
              ],
              const Gap(AppDimensions.spaceXL),
              CustomGradientButton(
                label: 'إنشاء حساب',
                isLoading: state.isLoading,
                onPressed: cubit.submit,
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ServerErrorBanner extends StatelessWidget {
  final String message;

  const _ServerErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spaceM,
        vertical: AppDimensions.spaceS,
      ),
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, color: AppColors.error, size: 20),
          const Gap(AppDimensions.spaceS),
          Expanded(
            child: Text(
              message,
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.right,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
