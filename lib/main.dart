import 'package:flutter/material.dart';
import 'package:islamiapp/splachScreen.dart';

void main() {
  runApp( IslamiAPP());
}
class IslamiAPP extends StatelessWidget {
 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes:{
        Splachscreen.routeName:(_)=>Splachscreen()
      } ,
      initialRoute: Splachscreen.routeName,
    );
  }
}