class Product {
  final int id;
  final String name;
  final String description;
  final String image;

  final double price;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.price,
  });
}

class ProductModel {
  List<Product> product = [];
  ProductModel({required this.product});

  factory ProductModel.fromJson(List json) {
    List<Product> temp = json.map((pro) {
      return Product(
        id: pro["id"],
        name: pro["name"],
        description: pro["description"],
        image: pro["imagePath"],
        price: pro['price'],
      );
    }).toList();
    return ProductModel(product: temp);
  }
}
