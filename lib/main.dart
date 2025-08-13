import 'package:flutter/material.dart';
import 'package:islamiapp/splashScreen.dart';

void main() {
  runApp( IslamiAPP());
}
class IslamiAPP extends StatelessWidget {
 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes:{
        Splashscreen.routeName:(_)=>Splashscreen()
      } ,
      initialRoute: Splashscreen.routeName,
    );
  }
}