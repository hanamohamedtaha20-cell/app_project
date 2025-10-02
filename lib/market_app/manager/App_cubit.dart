import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/product_details.dart';
import '../network/App_service.dart';
import 'App_state.dart';


class AppCubit extends Cubit<AppState>{
  Apiservice apiService =Apiservice();
  List<ProductCard> product = [];
  AppCubit():super(InitialState());
  getProduct()async{
    emit(LoadingState());
    try {
      product = (await apiService.getProduct());
      emit(SuccessState(product:  product));
    } on Exception catch (e) {
      emit(ErorrState(message: e.toString()));
    }
  }
}