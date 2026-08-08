import 'package:get_it/get_it.dart';
import '../../features/auth/auth/data/login/data_services/login_service.dart';
import '../../features/auth/auth/data/login/repositories/login_repository_impl.dart';
import '../../features/auth/auth/domain/login/repositories/login_repository.dart';
import '../../features/auth/auth/domain/login/usecases/login_usecase.dart';
import '../../features/auth/auth/presentation/cubits/login_cubit.dart';
import '../../features/auth/auth/data/signup/data_services/signup_service.dart';
import '../../features/auth/auth/data/signup/repositories/signup_repository_impl.dart';
import '../../features/auth/auth/domain/signup/repositories/signup_repository.dart';
import '../../features/auth/auth/domain/signup/usecases/signup_usecase.dart';
import '../../features/auth/auth/presentation/cubits/signup/signup_cubit.dart';
import '../networks/dio_factory.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Core
  final dio = await DioFactory.getDio();
  getIt.registerLazySingleton(() => dio);

  // ── Login ──────────────────────────────────────────────
  getIt.registerLazySingleton<LoginService>(() => LoginService(getIt()));

  getIt.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton(() => LoginUseCase(getIt()));

  getIt.registerFactory(() => LoginCubit(getIt()));

  // ── Signup ─────────────────────────────────────────────
  getIt.registerLazySingleton<SignupService>(() => SignupService(getIt()));

  getIt.registerLazySingleton<SignupRepository>(
    () => SignupRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton(() => SignupUseCase(getIt()));

  getIt.registerFactory(() => SignupCubit(getIt()));
}