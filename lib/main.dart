import 'package:flutter/material.dart';
import 'package:flutter_application_13/providers/auth_provider.dart';
import 'package:flutter_application_13/providers/cart_provider.dart';
import 'package:flutter_application_13/providers/product_provider.dart';
import 'package:flutter_application_13/screens/Login_Page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],

      child: MaterialApp(debugShowCheckedModeBanner: false, home: LoginPage()),
    );
  }
}
