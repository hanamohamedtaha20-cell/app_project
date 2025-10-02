import 'package:app_project/market_app/model/product_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../manager/App_cubit.dart';
import '../widgets/product_listview.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key,});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=>AppCubit()..getProduct(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          title: Text(" Market App",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        ),
        body:
        ProductListview(),
      ),
    );
  }
}
