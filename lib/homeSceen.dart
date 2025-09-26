import 'package:flutter/material.dart';
import 'package:islamiapp/item_selected.dart';
import 'package:islamiapp/item_unselcted.dart';
import 'package:islamiapp/tabs/aheths/ahdeth_tab.dart';
import 'package:islamiapp/tabs/quran/quran_tab.dart';
import 'package:islamiapp/tabs/radio/radio_tab.dart';
import 'package:islamiapp/tabs/sebha/sebha_tab.dart';
import 'package:islamiapp/tabs/time_tab.dart';

class homescreen extends StatefulWidget {
static const String routeName='/';

  @override
  State<homescreen> createState() => _homescreenState();
}

class _homescreenState extends State<homescreen> {
int currentIndex= 0;

List<Widget> tabs = [
    QuranTab(),
    AhdethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  List<String>backgrondimageName=[
      'quraan_background',
      'ahdths_background',
      'sbaha_background',
      'radio_background',
      'time_background',
  ];
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/images/${backgrondimageName[currentIndex]}.png',
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [ 
            Image.asset('assets/images/header.png',
             height: MediaQuery.sizeOf(context).height*0.15,
             fit: BoxFit.fitWidth,
            ),Expanded(child: tabs[currentIndex])],
        ),
      ),
    bottomNavigationBar: BottomNavigationBar(
       currentIndex: currentIndex,
       onTap: (index){
        if(currentIndex==index) return;
       currentIndex=index;
       setState(() {});
       },
        items: [
          BottomNavigationBarItem(
            icon: ItemUnselcted(imageName: 'quran'),
            activeIcon: ItemSelected(imageName: 'quran'),
            label: 'Quran',
          ),
           BottomNavigationBarItem(
            icon: ItemUnselcted(imageName: 'ahdeth'),
            activeIcon: ItemSelected(imageName: 'ahdeth'),
            label: 'Ahdeth',
           ),
            BottomNavigationBarItem(
            icon: ItemUnselcted(imageName: 'sebha'),
            activeIcon: ItemSelected(imageName: 'sebaha'),
            label: 'Sbaha',
           ),
            BottomNavigationBarItem(
            icon: ItemUnselcted(imageName: 'radio'),
            activeIcon: ItemSelected(imageName: 'radio'),
            label: 'Radio',
           ),
            BottomNavigationBarItem(
            icon: ItemUnselcted(imageName: 'time'),
            activeIcon: ItemSelected(imageName: 'time'),
            label: 'Time',
           ),
        ],
        
      ),
    
    );
  }
}