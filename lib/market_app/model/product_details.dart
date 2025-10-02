class ProductCard  {
  final String title;
  final dynamic price;
  final String description;
  final String category;
  final String image;

  const ProductCard({
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
  });
  factory ProductCard.fromJason({required Map<String ,dynamic> jason}){

    return ProductCard(
        title: jason["title"],
        price: jason["price"],
        description: jason["description"],
        category: jason["category"],
        image: jason["image"]
    );
  }
}