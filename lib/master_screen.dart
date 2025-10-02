
import 'package:app_project/coins_app/screens/homeScreenC.dart';
import 'package:app_project/market_app/screens/home_screen.dart';
import 'package:app_project/news_app/screens/homescreen.dart';
import 'package:app_project/styles.dart';
import 'package:flutter/material.dart';

class MasterScreen extends StatelessWidget {
  const MasterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
     appBar: AppBar(
       title: Text("Apps",style: Appstyles.textStyle30,),
       backgroundColor: Colors.black,
     ),
    body:
      Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(child: InkWell(
              onTap:(){
               Navigator.push(context, MaterialPageRoute(builder: (_)=> HomeScreen()),
               );
              },
              child: Container(
                child:Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Row(mainAxisAlignment: MainAxisAlignment.start,
                   children: [
                     Text("MarketApp",style: Appstyles.textStyle30.copyWith(fontSize: 40),),
                     SizedBox(width: 65,),
                     Icon(
                       Icons.arrow_forward_ios,
                       color: Colors.white,
                       size: 18,
                     ),
                   ],
                  ),
                ),
                width: double.infinity,
                decoration:BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white12
                ),

              ),
            )),

            SizedBox(height: 20,),
            Expanded(child: InkWell(
              onTap:(){
                Navigator.push(context, MaterialPageRoute(builder: (_)=> Homescreen()),
                );
              },
              child: Container(child:
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Row(mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text("NewsApp",style: Appstyles.textStyle30.copyWith(fontSize: 40),),
                    SizedBox(width: 90,),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 18,
                    ),
                  ],
                ),
              ),
                width: double.infinity,
                decoration:BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white12
                ) ,
              ),
            )),
            SizedBox(height: 20,),
            Expanded(child:
            InkWell(
              onTap:(){
                Navigator.push(context, MaterialPageRoute(builder: (_)=> Homescreenc()),
                );
              },
              child: Container(child:
              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Row(mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text("CoinsApp",style: Appstyles.textStyle30.copyWith(fontSize: 40),),
                    SizedBox(width: 90,),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 18,
                    ),
                  ],
                ),
              ),
                width: double.infinity,
                decoration:BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white12
                ),)
              ),
            )
          ],
        ),
      ),

    );
  }
}
