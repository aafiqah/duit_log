import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/index.dart';
import '../features/index.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabaseAnonKey,
  );

  getIt.registerLazySingleton<SupabaseClient>(
    () => Supabase.instance.client,
  );

  // Authentication
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<SupabaseClient>()),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<AuthRemoteDataSource>(),
    ),
  );

  // Authentication use cases
  getIt.registerLazySingleton(
    () => GetCurrentUser(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton(
    () => SignIn(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton(
    () => SignUp(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton(
    () => SignOut(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton(
    () => ResetPassword(getIt<AuthRepository>()),
  );

  // Authentication BLoC
  getIt.registerFactory(
    () => AuthBloc(
      getCurrentUser: getIt<GetCurrentUser>(),
      signIn: getIt<SignIn>(),
      signUp: getIt<SignUp>(),
      signOut: getIt<SignOut>(),
      resetPassword: getIt<ResetPassword>(),
      authStateChanges: getIt<AuthRepository>().authStateChanges,
    ),
  );
}
