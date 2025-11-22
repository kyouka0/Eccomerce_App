import 'package:flutter/material.dart';
import 'package:flutter_application_13/models/product_model.dart';
import 'package:flutter_application_13/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class ProductCustom extends StatelessWidget {
  final Product model;
  final int userId;
  const ProductCustom({super.key, required this.model, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            model.image,
            errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
          ),
          Text(model.name),
          Text(model.price.toString()),
          Consumer<CartProvider>(
            builder: (context, provider, child) {
              bool isAdded =
                  provider.cart?.products.any(
                    (element) => element.id == model.id,
                  ) ??
                  false;
      
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isAdded
                      ? const Color.fromARGB(255, 180, 37, 27)
                      : Colors.teal,
                ),
      
                onPressed: () async {
                  if (isAdded) {
                    await provider.RemoveFromCart(
                      userId: userId,
                      proId: model.id,
                    );
                  } else {
                    await provider.AddToCart(userId: userId, proId: model.id);
                  }
                },
                child: Text(
                  isAdded ? "Remove from cart " : "Add to cart",
                  style: TextStyle(color: Colors.white),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
