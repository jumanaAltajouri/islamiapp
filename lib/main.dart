import 'package:flutter/material.dart';
import 'package:islamiapp/app_theme.dart';
import 'package:islamiapp/tabs/aheths/hadeth_details_screen.dart';
import 'package:islamiapp/tabs/quran/quran_service.dart';
import 'package:islamiapp/tabs/quran/sura_details_screen.dart';
import 'homeSceen.dart';

  Future <void> main()async {
    WidgetsFlutterBinding.ensureInitialized();
  await QuranService.getMostRecentlySura();
  runApp( IslamiAPP());
}
class IslamiAPP extends StatelessWidget {
 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes:{
        homescreen.routeName:(_)=>homescreen(),
         SuraDetailsScreen.routeName:(_)=>SuraDetailsScreen(),
         hadethDetailsScreen.routeName:(_)=>hadethDetailsScreen(),
      } ,
     theme: AppTheme.lightTheme,
     darkTheme: AppTheme.darkTheme,
     themeMode: ThemeMode.dark,
    );
  }
}