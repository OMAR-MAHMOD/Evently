import 'package:evently/core/widgets/languageswitch.dart';
import 'package:evently/core/widgets/theme_switch.dart';
import 'package:evently/l10n/translations/app_localizations.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatelessWidget {
  static const rote = "/login";
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Image.asset(
                  "assets/images/EventlyLogo.png",
                  width: MediaQuery.sizeOf(context).width * 0.3,
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          TextFormField(
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.email,
              prefixIcon: Icon(Icons.email),
            ),
          ),
          SizedBox(height: 16),
          TextFormField(
            decoration: InputDecoration(
              hintText: AppLocalizations.of(context)!.password,
              prefixIcon: Icon(Icons.lock),
              suffixIcon: Icon(Icons.remove_red_eye),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {},
                child: Text(AppLocalizations.of(context)!.forgotPassword),
              ),
            ],
          ),
          SizedBox(height: 16),
          FilledButton(
            onPressed: () {},
            child: Text(AppLocalizations.of(context)!.login),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                AppLocalizations.of(context)!.dontHaveAnAccount,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              TextButton(
                onPressed: () {},
                child: Text(AppLocalizations.of(context)!.createAccount),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(26),
            child: Row(
              children: [
                Expanded(
                  child: Divider(color: Theme.of(context).colorScheme.primary),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(AppLocalizations.of(context)!.or),
                ),
                Expanded(
                  child: Divider(color: Theme.of(context).colorScheme.primary),
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/GoogleLogo.png", height: 24),
                SizedBox(width: 8),
                Text(AppLocalizations.of(context)!.loginWithgoogle),
              ],
            ),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Languageswitch(), ThemeSwitch()],
          ),
        ],
      ),
    );
  }
}
