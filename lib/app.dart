import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/splash_screen.dart';

class BayyinahApp extends StatelessWidget {
  const BayyinahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'بيّنة',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,

      // The whole app is Arabic + right-to-left, so we set that
      // at the root instead of per-screen.
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      home: const SplashScreen(),
    );
  }
}