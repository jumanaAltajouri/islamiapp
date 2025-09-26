import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islamiapp/app_theme.dart';


class RadioItam extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
     TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
  height: MediaQuery.of(context).size.height * 0.120,
  margin: EdgeInsets.all(8),
  decoration: BoxDecoration(
    color: AppTheme.primary,
    borderRadius: BorderRadius.circular(16),
  ),
  child: Stack(
    children: [

      Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: Container(
            height: MediaQuery.sizeOf(context).height * 0.1,
     
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(16),
            ),
            image: DecorationImage(
              image: AssetImage('assets/images/radiohome.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),

     
      Container(
        alignment: Alignment.center,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 9),
              child: Text(
                'Radio Ibrahim Al-Akdar',
                style: textTheme.titleLarge!.copyWith(
                  color: AppTheme.black
                )
              ),
            ),
            SizedBox(height: 8),
           Row(
            mainAxisAlignment: MainAxisAlignment.center,
            
            children: [
          SvgPicture.asset('assets/icons/Polygon 2.svg'),
          SizedBox(width: 20,),
          SvgPicture.asset('assets/icons/Volume High.svg'),
         
           ],)
          ],
        ),
      ),
    ],
  ),
);
  }
}