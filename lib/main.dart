import 'package:flutter/material.dart';
import 'homeSceen.dart';

void main() {
  runApp( IslamiAPP());
}
class IslamiAPP extends StatelessWidget {
 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes:{
        homescreen.routeName:(_)=>homescreen()
      } ,
      initialRoute: homescreen.routeName,
    );
  }
}