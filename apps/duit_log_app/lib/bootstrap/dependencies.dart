import 'package:core/router/index.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;

import '../app/index.dart';
import '../config/index.dart';
import '../features/index.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // Supabase
  await Supabase.initialize(url: Env.supabaseUrl, publishableKey: Env.supabaseAnonKey);

  getIt.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);

  // Authentication Data
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<SupabaseClient>()),
  );

  // Authentication Repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<AuthRemoteDataSource>()),
  );

  // Authentication Use Cases
  getIt.registerLazySingleton<GetCurrentUser>(() => GetCurrentUser(getIt<AuthRepository>()));

  getIt.registerLazySingleton<SignIn>(() => SignIn(getIt<AuthRepository>()));

  getIt.registerLazySingleton<SignUp>(() => SignUp(getIt<AuthRepository>()));

  getIt.registerLazySingleton<SignOut>(() => SignOut(getIt<AuthRepository>()));

  getIt.registerLazySingleton<ResetPassword>(() => ResetPassword(getIt<AuthRepository>()));

  getIt.registerLazySingleton<UpdatePassword>(() => UpdatePassword(getIt<AuthRepository>()));

  // Authentication BLoC
  getIt.registerLazySingleton<AuthBloc>(
    () => AuthBloc(
      getCurrentUser: getIt<GetCurrentUser>(),
      signIn: getIt<SignIn>(),
      signUp: getIt<SignUp>(),
      signOut: getIt<SignOut>(),
      resetPassword: getIt<ResetPassword>(),
      authStateChanges: getIt<AuthRepository>().authStateChanges,
    ),
    dispose: (bloc) => bloc.close(),
  );

  // Authentication Router Notifier
  getIt.registerLazySingleton<AuthRouterNotifier<AuthState>>(() {
    final authBloc = getIt<AuthBloc>();

    return AuthRouterNotifier<AuthState>(
      stateChanges: authBloc.stream,
      initialState: authBloc.state,
      resolveStatus: (state) {
        return switch (state.status) {
          AuthStatus.authenticated => AuthRouterStatus.authenticated,

          AuthStatus.unauthenticated => AuthRouterStatus.unauthenticated,

          AuthStatus.unknown => null,
        };
      },
    );
  }, dispose: (notifier) => notifier.dispose());

  // GoRouter
  getIt.registerLazySingleton<GoRouter>(
    () => AppRouter.create(authNotifier: getIt<AuthRouterNotifier<AuthState>>()),
    dispose: (router) => router.dispose(),
  );
}
