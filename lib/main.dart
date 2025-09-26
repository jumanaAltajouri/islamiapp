import 'package:flutter/material.dart';
import 'package:islamiapp/app_theme.dart';
import 'package:islamiapp/tabs/aheths/hadeth_details_screen.dart';
import 'package:islamiapp/tabs/quran/quran_service.dart';
import 'package:islamiapp/tabs/quran/sura_details_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'homeSceen.dart';
import 'onboarding_screen.dart'; // اضفته هنا

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await QuranService.getMostRecentlySura();

  // نشيك اذا المستخدم شاف ال Onboarding قبل
  final prefs = await SharedPreferences.getInstance();
  final seenOnboarding = prefs.getBool('seenOnboarding') ?? false;

  runApp(IslamiAPP(seenOnboarding: seenOnboarding));
}

class IslamiAPP extends StatelessWidget {
  final bool seenOnboarding;
  const IslamiAPP({super.key, required this.seenOnboarding});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        homescreen.routeName: (_) => homescreen(),
        SuraDetailsScreen.routeName: (_) => SuraDetailsScreen(),
        hadethDetailsScreen.routeName: (_) => hadethDetailsScreen(),
       OnboardingScreen.routeName: (_) => OnboardingScreen(), 
      },
      initialRoute: "/onboarding",
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
   
    );
  }
}
