import 'package:flutter/material.dart';
import 'package:islamiapp/app_theme.dart';

class Loadingindicator extends StatelessWidget {

Color? color;
Loadingindicator({this.color});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(color: AppTheme.primary,));
  }
}