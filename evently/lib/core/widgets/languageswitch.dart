import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently/core/providers/app_config_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Languageswitch extends StatefulWidget {
  const Languageswitch({super.key});

  @override
  State<Languageswitch> createState() => _LanguageswitchState();
}

class _LanguageswitchState extends State<Languageswitch> {
  String local = "en";
  late AppConfigProvider provider;
  @override
  Widget build(BuildContext context) {
    provider = Provider.of<AppConfigProvider>(context);

    return AnimatedToggleSwitch<String>.rolling(
      current: provider.local,
      values: ["en", "ar"],
      iconBuilder: (value, selected) {
        if (value == "en") {
          return Image.asset("assets/images/LR.png");
        } else {
          return Image.asset("assets/images/EG.png");
        }
      },
      onChanged: (local) {
        provider.changeLocal(local);
      },
      styleBuilder: (i) =>
          ToggleStyle(indicatorColor: Theme.of(context).colorScheme.primary),
      style: ToggleStyle(borderColor: Theme.of(context).colorScheme.primary),
    );
  }
}
