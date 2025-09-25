import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islamiapp/tabs/aheths/hdeth_items.dart';

class AhdethTab extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 12, bottom: 20),
      child: CarouselSlider.builder(
        itemCount:50 ,
         itemBuilder: (_, index,_)=>HdethItems(index:index), 
         options: CarouselOptions(
            height: double.infinity,
            enlargeCenterPage: true,
            enlargeFactor: 0.3,
         )),
    );
       
  }
}