class CartModel {
  final double totalPrice;
  List<CartProduct> products = [];

  CartModel({required this.totalPrice, required this.products});

  factory CartModel.fromJson(Map<String, dynamic> json) {
    List<CartProduct> temp = json["products"].map<CartProduct>((pro) {
      return CartProduct(
        id: pro["id"],
        name: pro["name"],
        image: pro["imagePath"],
        price: pro["price"],
      );
    }).toList();
    return CartModel(totalPrice: json["totalPrice"], products: temp);
  }
}

class CartProduct {
  final int id;
  final String name;
  final String image;
  final double price;

  CartProduct({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });
}
