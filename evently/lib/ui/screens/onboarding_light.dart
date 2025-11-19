import 'package:evently/core/widgets/languageswitch.dart';
import 'package:evently/core/widgets/theme_switch.dart';
import 'package:evently/l10n/translations/app_localizations.dart';
import 'package:evently/ui/screens/auth/loginscreen.dart';
import 'package:flutter/material.dart';

class Onboarding extends StatelessWidget {
  static const String route = "/Onboarding";
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/horezintal_logo.png", height: 80),
                ],
              ),
              Expanded(child: Image.asset("assets/images/being-creative.png")),
              SizedBox(height: 16),
              Text(
                AppLocalizations.of(context)!.personalizeYourExperience,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 16),

              Text(
                AppLocalizations.of(context)!.personalizeYourExperienceMessage,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Row(
                children: [
                  Text(
                    AppLocalizations.of(context)!.language,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Spacer(),
                  Languageswitch(),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    AppLocalizations.of(context)!.theme,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Spacer(),
                  ThemeSwitch(),
                ],
              ),
              SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, Loginscreen.rote);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Text(AppLocalizations.of(context)!.letsGo)],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
