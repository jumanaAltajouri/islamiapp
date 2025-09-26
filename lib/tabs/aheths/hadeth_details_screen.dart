import 'package:flutter/material.dart';
import 'package:islamiapp/app_theme.dart';
import 'package:islamiapp/tabs/aheths/ahdeth.dart';


class hadethDetailsScreen extends StatelessWidget {
static const String routeName='/hdeth deatlis ';

  @override
  Widget build(BuildContext context) {
  Ahdeth ahdeth = ModalRoute.of(context)!.settings.arguments as Ahdeth;
  
    TextTheme textTheme= Theme.of(context).textTheme;
    double screenHeight = MediaQuery.sizeOf(context).height;

    return Scaffold(
   appBar: AppBar(title: Text('Hadeth${ahdeth.num}')),
   body: Column(
    children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  'assets/images/datalis_left.png',
                  height: screenHeight * 0.1,
                  fit: BoxFit.fill,
                ),
                Text(
                  ahdeth.title,
                  style: textTheme.headlineSmall!.copyWith(
                    color: AppTheme.primary,
                  ),
                ),
                Image.asset(
                  'assets/images/datalis_right.png',
                  height: screenHeight * 0.1,
                  fit: BoxFit.fill,
                ),
              ],
            ),
          ),
          Expanded(
            child:
            ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemBuilder: (_, index) => Text(
                ahdeth.content[index],
                style: textTheme.titleLarge!.copyWith(color: AppTheme.primary),
                textAlign: TextAlign.center,
              ),
              separatorBuilder: (_, index) => SizedBox(height: 12),
              itemCount: ahdeth.content.length,

            ),
          ),
          Image.asset(
            'assets/images/datalies_bottom.png',
            width: double.infinity,
            fit: BoxFit.fill,
          ),
        ],
   ),
    );
  }
}

 