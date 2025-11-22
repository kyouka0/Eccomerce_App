import 'package:flutter/material.dart';
import 'package:flutter_application_13/providers/cart_provider.dart';
import 'package:flutter_application_13/widgets/cart_custom.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  final int userId;
  const CartPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cart Page",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,

        backgroundColor: Colors.teal,
      ),
      body: Consumer<CartProvider>(
        builder: (context, provider, child) {
          var cartlist = provider.cart?.products;
          if (cartlist == null) {
            provider.Cart(userId: userId);
            return Center(child: CircularProgressIndicator());
          } else if (cartlist.isEmpty) {
            return Text("This Cart is Empty");
          } else {
            return Container(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 244, 255, 254),
              ),
              child: ListView.builder(
                itemCount: cartlist.length,
                itemBuilder: (context, index) {
                  return CartCustom(model: cartlist[index], userId: userId);
                },
              ),
            );
          }
        },
      ),
    );
  }
}
