import 'package:flutter/material.dart';
import 'package:flutter_application_13/models/cart_model.dart';
import 'package:flutter_application_13/service/cartt_service.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cart;
  String? massege;

  Future<void> Cart({required int userId}) async {
    cart = await CartService.GetAll(userId: userId);
    notifyListeners();
  }

  Future<void> AddToCart({required int userId, required int proId}) async {
    massege = await CartService.AddToCart(proId: proId, userId: userId);
    await Cart(userId: userId);
    notifyListeners();
  }

  Future<void> RemoveFromCart({required int userId, required int proId}) async {
    massege = await CartService.RemoveFromCart(proId: proId, userId: userId);
    await Cart(userId: userId);
    notifyListeners();
  }
}
