import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ItemUnselcted extends StatelessWidget {
  String imageName;

ItemUnselcted({required this.imageName});

  @override
  Widget build(BuildContext context) {
    return  SvgPicture.asset('assets/icons/$imageName.svg', width:30 ,height: 30,fit: BoxFit.fill,);
  }
}