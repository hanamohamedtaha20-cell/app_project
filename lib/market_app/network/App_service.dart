import 'package:dio/dio.dart';
import '../model/product_details.dart';

class Apiservice{
  Dio dio = Dio();
  Future<List<ProductCard>>getProduct()async{
    var response =await dio.get("https://fakestoreapi.com/products");
    var jason = response.data;
    List<ProductCard> coins = [];
    for(var item in jason){
      coins.add(
        ProductCard.fromJason(jason: item),
      );
    }
    return coins;
  }
}