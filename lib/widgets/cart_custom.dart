import 'package:flutter/material.dart';
import 'package:flutter_application_13/models/cart_model.dart';
import 'package:flutter_application_13/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CartCustom extends StatelessWidget {
  CartProduct model;
  int userId;
  CartCustom({required this.model, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: ListTile(
        title: Text(model.name,style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0), fontWeight: FontWeight.bold),),
        subtitle: Text(model.price.toString()),
        leading: Image.network(
          model.image,
          errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
        ),
        trailing: IconButton(
          onPressed: () {
            context.read<CartProvider>().RemoveFromCart(
              userId: userId,
              proId: model.id,
            );
          },
          icon: Icon(Icons.remove),
        ),
      ),
    );
  }
}
