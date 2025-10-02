class Coins {
  final String name;
  final String image;
  final String symbol;
  final dynamic current_price;

  Coins ({required this.name, required this.image, required this.symbol , required this.current_price});

  factory Coins.fromJason({required Map<String ,dynamic> jason}){

    return Coins(name: jason["name"],
        image: jason["image"],
        symbol: jason["symbol"],
        current_price: jason["current_price"]);
  }
}