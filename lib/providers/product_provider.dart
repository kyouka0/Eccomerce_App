import 'package:flutter/material.dart';
import 'package:flutter_application_13/models/product_model.dart';
import 'package:flutter_application_13/service/product_service.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? product;
  Future<void> GetAll() async {
    product = await ProductService.GetAll();
    notifyListeners();
  }
}
