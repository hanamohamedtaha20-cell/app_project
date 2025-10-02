import 'package:app_project/coins_app/model/coinsData.dart';

abstract class AppState  {}
class InitialState extends AppState{}
class LoadingState extends AppState{}
class SuccessState extends AppState{
  final List<Coins> coins;

  SuccessState({required this.coins});
}
class ErorrState extends AppState{
  final String message;

  ErorrState({required this.message});
}