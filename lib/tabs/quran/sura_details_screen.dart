import 'package:flutter/material.dart';
import 'package:islamiapp/LoadingIndicator.dart';
import 'package:islamiapp/app_theme.dart';
import 'package:islamiapp/tabs/quran/quran_service.dart';
import 'package:islamiapp/tabs/quran/sura.dart';

class SuraDetailsScreen extends StatefulWidget {
static const String routeName='/sura deatlis ';

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
late Sura sura ;

List<String> ayat =[];

  @override
  Widget build(BuildContext context) {
   sura = ModalRoute.of(context)!.settings.arguments as Sura;
   if(ayat.isEmpty){
    loadSura();}
    TextTheme textTheme= Theme.of(context).textTheme;
    double screenHeight = MediaQuery.sizeOf(context).height;

    return Scaffold(
   appBar: AppBar(title: Text(sura.englishNames)),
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
                  sura.arbicNames,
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
            child: ayat.isEmpty ?
             Loadingindicator():
            ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemBuilder: (_, index) => Text(
                ayat[index],
                style: textTheme.titleLarge!.copyWith(color: AppTheme.primary),
                textAlign: TextAlign.center,
              ),
              separatorBuilder: (_, index) => SizedBox(height: 12),
              itemCount: ayat.length,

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

  Future<void> loadSura() async{
    String suraFilecontent =await QuranService.loadSurafile(sura.num);
    ayat= suraFilecontent.split('\r\n');
    setState(() {});
  }
} 