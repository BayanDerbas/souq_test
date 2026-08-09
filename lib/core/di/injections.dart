import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../../features/auth/auth/data/login/data_services/login_service.dart';
import '../../features/auth/auth/data/login/repositories/login_repository_impl.dart';
import '../../features/auth/auth/domain/login/repositories/login_repository.dart';
import '../../features/auth/auth/domain/login/usecases/login_usecase.dart';
import '../../features/auth/auth/presentation/cubits/login/login_cubit.dart';
import '../../features/auth/auth/data/signup/data_services/signup_service.dart';
import '../../features/auth/auth/data/signup/repositories/signup_repository_impl.dart';
import '../../features/auth/auth/domain/signup/repositories/signup_repository.dart';
import '../../features/auth/auth/domain/signup/usecases/signup_usecase.dart';
import '../../features/auth/auth/presentation/cubits/signup/signup_cubit.dart';
import '../../features/auth/profile/data/data_services/users_service.dart';
import '../../features/auth/profile/data/repositories/users_repository_impl.dart';
import '../../features/auth/profile/domain/repositories/users_repository.dart';
import '../../features/auth/profile/domain/usecases/get_all_users_usecase.dart';
import '../../features/auth/profile/presentation/cubits/profile_cubit.dart';
import '../../features/cart/data/data_services/cart_service.dart';
import '../../features/cart/data/repositories/cart_repository_impl.dart';
import '../../features/cart/domain/repositories/cart_repoitory.dart';
import '../../features/cart/domain/usecases/add_to_cart/add_to_cart_usecase.dart';
import '../../features/cart/domain/usecases/add_to_cart/get_saved_cart_usecase.dart';
import '../../features/cart/domain/usecases/add_to_cart/move_cart_to_saved_usecase.dart';
import '../../features/cart/domain/usecases/add_to_cart/update_cart_quantity_usecase.dart';
import '../../features/cart/domain/usecases/get_carts/get_carts_usecase.dart';
import '../../features/cart/domain/usecases/remove_from_cart/remove_from_cart_usecase.dart';
import '../../features/cart/presentation/cubits/cart_cubit.dart';
import '../../features/home/data/data_services/home_service.dart';
import '../../features/home/data/repositories/home_repository_impl.dart';
import '../../features/home/domain/repositories/home_repository.dart';
import '../../features/home/domain/usecases/get_cateogries_usecase.dart';
import '../../features/home/domain/usecases/get_product_usecase.dart';
import '../../features/home/presentation/cubits/home/home_cubit.dart';
import '../../features/product_details/data/data_sources/product_service.dart';
import '../../features/product_details/data/repositories/product_repositpry_impl.dart';
import '../../features/product_details/domain/repositories/product_repository.dart';
import '../../features/product_details/domain/usecase/get_product_details_usecase.dart';
import '../../features/product_details/presentation/cubits/product_details/product_details_cubit.dart';
import '../networks/dio_factory.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Core
  final dio = await DioFactory.getDio();
  getIt.registerLazySingleton(() => dio);

  // ── Users (fakestoreapi.com — separate host, no auth interceptors) ──────
  getIt.registerLazySingleton<UsersService>(() => UsersService(getIt()));

  getIt.registerLazySingleton<UsersRepository>(
    () => UsersRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton(() => GetAllUsersUseCase(getIt()));

  // ── Login ──────────────────────────────────────────────
  getIt.registerLazySingleton<LoginService>(() => LoginService(getIt()));

  getIt.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(getIt(), getIt<UsersRepository>()),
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

  // ── Home ───────────────────────────────────────────────
  getIt.registerLazySingleton<HomeService>(() => HomeService(getIt()));

  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton(() => GetProductsUseCase(getIt()));
  getIt.registerLazySingleton(() => GetCategoriesUseCase(getIt()));

  getIt.registerFactory(() => HomeCubit(getIt(), getIt(), getIt()));
  // ── Product Details ─────────────────────────────────────
  getIt.registerLazySingleton<ProductService>(() => ProductService(getIt()));

  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton(() => GetProductDetailsUseCase(getIt()));

  getIt.registerFactory(
    () => ProductDetailsCubit(getIt(), getIt<AddToCartUseCase>()),
  );

  // ── Cart ───────────────────────────────────────────────
  getIt.registerLazySingleton<CartService>(() => CartService(getIt()));
  getIt.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(
      getIt<CartService>(),
      getIt<GetAllUsersUseCase>(),
      getIt<GetProductsUseCase>(),
    ),
  );
  getIt.registerLazySingleton(() => AddToCartUseCase(getIt()));
  getIt.registerLazySingleton(() => GetCartItemsUseCase(getIt()));
  getIt.registerLazySingleton(() => RemoveFromCartUseCase(getIt()));
  getIt.registerLazySingleton(() => GetSavedCartUseCase(getIt()));
  getIt.registerLazySingleton(() => MoveCartToSavedUseCase(getIt()));
  getIt.registerLazySingleton(() => UpdateCartQuantityUseCase(getIt()));

  getIt.registerFactory(
    () => CartCubit(getIt(), getIt(), getIt(), getIt(), getIt()),
  );
  // ── Profile ────────────────────────────────────────────
  getIt.registerFactory(() => ProfileCubit(getIt<GetAllUsersUseCase>()));
}
