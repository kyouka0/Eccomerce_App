import 'package:flutter/material.dart';
import 'package:flutter_application_13/providers/product_provider.dart';
import 'package:flutter_application_13/screens/cart_page.dart';
import 'package:flutter_application_13/widgets/product_custom.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  final int userid;
  const HomePage({super.key, required this.userid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Page ", style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          final productlist = provider.product?.product;
          if (productlist == null) {
            provider.GetAll();
            return Center(child: CircularProgressIndicator());
          } else {
            return Container(
              decoration: BoxDecoration(
                color:  const Color.fromARGB(255, 244, 255, 254)
              ),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemCount: productlist.length,
                itemBuilder: (context, index) {
                  return ProductCustom(model: productlist[index], userId: userid);
                },
              ),
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CartPage(userId: userid)),
          );
        },
        child: Icon(Icons.shopping_cart_sharp),
      ),
    );
  }
}
