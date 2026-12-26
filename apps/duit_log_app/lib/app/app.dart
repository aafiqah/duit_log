import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:duit_log_app/features/auth/presentation/cubit/switchLanguage/switch_languange_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations, GlobalCupertinoLocalizations;
import 'package:go_router/go_router.dart';

import '../bootstrap/index.dart';
import '../features/index.dart';
import '../l10n/index.dart';
import 'index.dart';

class DuitLogApp extends StatelessWidget {
  const DuitLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<AuthBloc>()),
        BlocProvider(create: (context) => SwitchLanguageCubit()),
      ],
      child: BlocBuilder<SwitchLanguageCubit, SwitchLanguageState>(
        builder: (context, switchLanguageState) {
          return MaterialApp.router(
            title: 'Duit Log',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: ThemeMode.system,
            locale: switchLanguageState.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            localeResolutionCallback: (locale, supportedLocales) {
              for (var supported in supportedLocales) {
                if (supported.languageCode == locale?.languageCode) {
                  return supported;
                }
              }
              return supportedLocales.first;
            },
            routerConfig: getIt<GoRouter>(),
          );
        },
      ),
    );
  }
}
