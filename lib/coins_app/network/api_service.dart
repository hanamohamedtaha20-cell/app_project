import 'package:dio/dio.dart';
import '../model/coinsData.dart';

class Apiservice{
  Dio dio = Dio();
  Future<List<Coins>>getCoins()async{
    var response =await dio.get("https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&ids=bitcoin,ethereum,tether,ripple,binancecoin,solana,usd-coin,staked-ether&order=market_cap_desc&per_page=100&page=1&sparkline=false&price_change_percentage=24h");
    var jason = response.data;
    List<Coins> coins = [];
    for(var item in jason){
      coins.add(
        Coins.fromJason(jason: item),
      );
    }
    return coins;
  }
}