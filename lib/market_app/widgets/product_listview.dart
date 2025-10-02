import 'package:app_project/market_app/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../manager/App_state.dart';
import '../manager/App_cubit.dart';

class ProductListview extends StatelessWidget {
  const ProductListview({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<AppCubit,AppState>(builder: (context,state){
      if(state is SuccessState){
        return  ListView.builder(itemBuilder: (context,index){
          return ProductItem(productCard: state.product[index] );
        }, itemCount:state.product.length,
        );
      }
      else if(state is ErorrState){
        return Center(child: Text("error is ${state.message}"));
      }
      else{
        return Center(child: CircularProgressIndicator());
      }
    });
  }
}