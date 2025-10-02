import 'package:app_project/coins_app/model/coinsData.dart';
import 'package:bloc/bloc.dart';
import '../network/api_service.dart';
import 'app_state.dart';

class AppCubit extends Cubit<AppState>{
  Apiservice apiService = Apiservice();
  List<Coins> NewCoins = [];
  AppCubit():super(InitialState());
  getcoins()async{
    emit(LoadingState());
    try {
      NewCoins= await apiService.getCoins();
      emit(SuccessState(coins: NewCoins));
    } on Exception catch (e) {
      emit(ErorrState(message: e.toString()));
    }
  }
}