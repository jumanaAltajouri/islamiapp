import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islamiapp/app_theme.dart';
import 'package:islamiapp/tabs/quran/most_recently_section.dart';
import 'package:islamiapp/tabs/quran/quran_service.dart';
import 'package:islamiapp/tabs/quran/sura.dart';
import 'package:islamiapp/tabs/quran/sura_details_screen.dart';
import 'sura_items.dart';
class QuranTab extends StatefulWidget {

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.sizeOf(context).width;
    TextTheme textTheme =Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            style: textTheme.titleMedium,
            decoration: InputDecoration(
              hintText: 'sura Name',
              prefixIcon: SvgPicture.asset(
                'assets/icons/quran.svg',
                colorFilter: ColorFilter.mode(AppTheme.primary, BlendMode.srcIn),
                height:22 ,
                width: 22,
                fit: BoxFit.scaleDown,
              ),
            ),
             onChanged: (query){
              QuranService.suraSerach(query);
              setState(() {});
             },
          ),
        ),
       MostRecentlySection(),
        Padding(
          padding:  EdgeInsets.symmetric(vertical: 10,horizontal: 20),
          child: Text('Suras List', style: Theme.of(context).textTheme.titleMedium),
        ),
        Expanded(
          child: ListView.separated(
           padding:EdgeInsets.symmetric(horizontal: 20) , 
            itemBuilder: (_, index) {
              Sura sura =QuranService.suraSearchResult[index];
             return InkWell(
                onTap: () async {
                  QuranService.addsuraToMosttesently(sura);
                 await Navigator.of(
                    context,
                  ).pushNamed(SuraDetailsScreen.routeName, arguments: sura);
                  setState(() {});
                },
                child: SuraItems(sura),
              );
            },
            itemCount: QuranService.suraSearchResult.length,
            separatorBuilder:(_,_)=>
            Divider(thickness: 1,color: AppTheme.white,
            indent:screenWidth*0.1 ,
            endIndent: screenWidth*0.1,
            ) ,
            )),
      ],
    );
  }
}