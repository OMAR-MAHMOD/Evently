import 'package:evently/core/providers/app_config_provider.dart';
import 'package:evently/core/theme/app_theme.dart';
import 'package:evently/l10n/translations/app_localizations.dart';
import 'package:evently/ui/screens/auth/loginscreen.dart';
import 'package:evently/ui/screens/auth/registeration.dart';
import 'package:evently/ui/screens/onboarding_light.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppConfigProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appConfigProvider = Provider.of<AppConfigProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      locale: Locale(appConfigProvider.local),
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: appConfigProvider.themeMode,
      initialRoute: Loginscreen.rote,
      routes: {
        Onboarding.route: (_) => Onboarding(),
        Loginscreen.rote: (_) => Loginscreen(),
        RegisterationScreen.rote: (_) => RegisterationScreen(),
      },
    );
  }
}
