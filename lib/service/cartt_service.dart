import 'package:dio/dio.dart';
import 'package:flutter_application_13/models/cart_model.dart';

class CartService {
  static Dio dio = Dio();
  static Future<CartModel> GetAll({required int userId}) async {
    try {
      Response response = await dio.get(
        "https://ecommerceflutter2.runasp.net/api/Cart/$userId",
      );
      return CartModel.fromJson(response.data);
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }

  static Future<String> AddToCart({
    required int proId,
    required int userId,
  }) async {
    try {
      Response response = await dio.post(
        "https://ecommerceflutter2.runasp.net/api/Cart/$userId/add-product",
        data: {"productId": proId},
      );
      return response.data["message"];
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }

  static Future<String> RemoveFromCart({
    required int proId,
    required int userId,
  }) async {
    try {
      Response response = await dio.delete(
        "https://ecommerceflutter2.runasp.net/api/Cart/$userId/remove-product",
        data: {"productId": proId},
      );
      return response.data["message"];
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }
}
