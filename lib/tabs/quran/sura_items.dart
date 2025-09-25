import 'package:flutter/material.dart';
import 'package:islamiapp/tabs/quran/sura.dart';
class SuraItems extends StatelessWidget {
    Sura sura ;


   SuraItems( this.sura);

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Container(
          height: 52,
          width: 52,
          margin:EdgeInsets.only(right: 24,) ,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/images/sur_number_frame.png')
            ),
          ),
          child: Text('${sura.num}',style: textTheme.titleLarge,)
          ),
          Column(
            children: [
              Text(sura.englishNames,style: textTheme.titleLarge,),
              Text('${sura.ayatNumber} Verses  ',style: textTheme.titleSmall,)
            
            ],
          ),
          Spacer(),
          Text(sura.arbicNames,style: textTheme.titleSmall,)
      ],
    );
  }
}