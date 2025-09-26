import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamiapp/LoadingIndicator.dart';
import 'package:islamiapp/app_theme.dart';
import 'package:islamiapp/tabs/aheths/ahdeth.dart';
import 'package:islamiapp/tabs/aheths/ahdeth_tab.dart';
import 'package:islamiapp/tabs/aheths/hadeth_details_screen.dart';

class HdethItems extends StatefulWidget {
  int index;

  HdethItems({required this.index});

  @override
  State<HdethItems> createState() => _HdethItemsState();
}

class _HdethItemsState extends State<HdethItems> {
  Ahdeth? ahdeth;

  @override
  Widget build(BuildContext context) {
    if(ahdeth == null){
      loadahdeth();
      }
    TextTheme textTheme = Theme.of(context).textTheme;
    double screenHeight = MediaQuery.sizeOf(context).height;
    return InkWell(
      onTap:(){
        Navigator.of(context).pushNamed(hadethDetailsScreen.routeName,arguments: ahdeth);
      } ,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: AppTheme.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 12, left: 8, right: 8),
      
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/images/left_hadeth.png',
                    fit: BoxFit.fill,
                    height: screenHeight * 0.1,
                  ),
                  if (ahdeth != null)
                    Expanded(
                      child: Text(
                        ahdeth!.title,
                        style: textTheme.headlineSmall!.copyWith(
                          color: AppTheme.black,
                        ),
                      ),
                    ),
                  Image.asset(
                    'assets/images/right_hadeth.png',
                    fit: BoxFit.fill,
                    height: screenHeight * 0.1,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/hadeth_background.png'),
                  ),
                ),
                child: ahdeth == null
                    ? Loadingindicator()
                    : ListView.separated(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (_, index) => Text(
                          ahdeth!.content[index],
                          textAlign: TextAlign.center,
                          style: textTheme.titleMedium!.copyWith(
                            color: AppTheme.black,
                          ),
                        ),
                        separatorBuilder: (_, _) => SizedBox(),
                        itemCount: ahdeth!.content.length,
                      ),
              ),
            ),
            Image.asset(
              'assets/images/mosque.png',
              width: double.infinity,
              fit: BoxFit.fill,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> loadahdeth() async {
    String ahdethFileContent = await rootBundle.loadString(
      'assets/text/h${widget.index + 1}.txt',
    );

    List<String> ahdethLines = ahdethFileContent.split('\n');
    String title =ahdethLines[0];
    ahdethLines.removeAt(0);
    List<String>content =ahdethLines;
    ahdeth = Ahdeth(title: title, content: content, num: widget.index + 1);
    setState(() {});
  }
}
