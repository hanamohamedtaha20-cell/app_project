import '../model/product_details.dart';

abstract class AppState  {}
class InitialState extends AppState{}
class LoadingState extends AppState{}
class SuccessState extends AppState{
  final List<ProductCard> product;
  SuccessState({required this.product});
}
class ErorrState extends AppState{
  final String message;

  ErorrState({required this.message});
}