import 'package:app_project/coins_app/manager/app_cubit.dart';
import 'package:app_project/coins_app/manager/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'card_item.dart';

class CoinsListview extends StatelessWidget {
  const CoinsListview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit,AppState>(builder: (context,state){
      if(state is SuccessState){
        return  ListView.builder(itemBuilder: (context,index){
          return CryptoCard(Coins: state.coins [index]);
        }, itemCount:state.coins.length,
        );
      }
      else if (state is ErorrState){
        return Text("Error is ${state.message}");
      }
      else {
        return Center(child: CircularProgressIndicator());
      }
    });

  }
}