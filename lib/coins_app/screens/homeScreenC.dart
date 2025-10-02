import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_project/coins_app/manager/app_cubit.dart';
import '../widgets/coins_listview.dart';

class Homescreenc extends StatelessWidget {
  const Homescreenc({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>AppCubit()..getcoins(),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text("Crypto Tracker",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        ),
        body: CoinsListview(),
      ),
    );

  }
}