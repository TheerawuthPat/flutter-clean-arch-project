import 'package:app_clean_arch/app/config/env.dart';
import 'package:app_clean_arch/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import 'app/di/locator.dart';
import 'app/router/app_router.dart';
import 'app/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final appConfig = di<AppConfig>();
    return MaterialApp.router(
      title: 'Clean App',
      localizationsDelegates: const [AppLocalizations.delegate],
      supportedLocales: const [Locale('en'), Locale('th')],
      routerConfig: appRouter,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      builder: (context, child) {
        if (appConfig.env == AppEnv.prod) return child!;
        return Banner(
          message: appConfig.label,
          location: BannerLocation.topStart,
          child: child!,
        );
      },
    );
  }
}
