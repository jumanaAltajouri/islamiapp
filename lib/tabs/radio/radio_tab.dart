import 'package:flutter/material.dart';
import 'package:islamiapp/app_theme.dart';
import 'package:islamiapp/tabs/radio/radio_item.dart';

class RadioTab extends StatefulWidget {


  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
 
  @override
  Widget build(BuildContext context) {
     TextTheme textTheme = Theme.of(context).textTheme;
    return DefaultTabController(
  length: 2,
  child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 16),
    child: Column(
      
      children: [
        
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.primary, width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: TabBar(
            labelColor: Colors.black,
            unselectedLabelColor: Colors.white,
            indicator: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(12),
            ),
           
            labelPadding: EdgeInsets.zero,
            tabs: [
              Tab(
                child: Container(
                  alignment: Alignment.center,
                  child: Text('Radio' , style: TextStyle(fontSize: 16 , fontWeight: FontWeight.w700)
                  ,),
                ),
              ),
              Tab(
                child: Container(
                  alignment: Alignment.center,
                  child: Text('Reciters' , style: TextStyle(fontSize: 16 , fontWeight: FontWeight.w700) ),
                ),
              ),
            ],
          ),
        ),
    
      
        Expanded(
          child: TabBarView(
            children: [
             ListView.builder(
            
              itemBuilder: (_,index)=> RadioItam() , itemCount: 10,),
             ListView.builder(itemBuilder: (_,index)=> RadioItam() , itemCount: 4,),
            ],
          ),
        ),
      ],
    ),
  ),
);
  }
}