import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:calculator_app/features/home_screen/ui/home_screen.dart';

final ValueNotifier<ThemeMode> themeNotifier =
    ValueNotifier<ThemeMode>(ThemeMode.dark);

class Calculator_App_UI extends StatelessWidget {
  const Calculator_App_UI({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, _) {
        return MaterialApp(
      supportedLocales: context.supportedLocales,

      locale: context.locale,
          title: "BodyCalculator",
          themeMode: currentMode, // <-- THEME EDIT
          theme: ThemeData(
            brightness: Brightness.light,
            iconTheme: const IconThemeData(size: 24.0, color: Colors.black87),
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            iconTheme: const IconThemeData(size: 24.0, color: Colors.white),
          ),
          debugShowCheckedModeBanner: false,
          home: const HomeScreen(),
        );
      },
    );
  }
}