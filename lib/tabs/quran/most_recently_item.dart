import 'package:flutter/material.dart';
import 'package:islamiapp/app_theme.dart';
import 'package:islamiapp/tabs/quran/sura.dart';

class MostRecentlyItem extends StatelessWidget {

Sura sura;

MostRecentlyItem(this.sura);

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Size screensize =MediaQuery.sizeOf(context);
    return Container(
      padding: EdgeInsets.only(left: 12,right: 8),
      height: double.infinity,
      width: screensize.width *0.7,
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child:Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
           Text(sura.englishNames, style: textTheme.headlineSmall!.copyWith(color: AppTheme.black)),
           Text(sura.arbicNames,style: textTheme.headlineSmall!.copyWith(color: AppTheme.black)),
           Text('${sura.ayatNumber} Verses',style: textTheme.titleSmall!.copyWith(color: AppTheme.black)),
          ],
        ),
        Image.asset('assets/images/resently.png',
        height: screensize.height*0.14, 
        width: screensize.width*0.3,
        fit: BoxFit.fill,)
      ],
    ) ,);
  }
}