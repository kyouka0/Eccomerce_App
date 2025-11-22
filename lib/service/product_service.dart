import 'package:dio/dio.dart';
import 'package:flutter_application_13/models/product_model.dart';

class ProductService {
  static Dio dio = Dio();
  static Future<ProductModel> GetAll() async {
    try {
      Response response = await dio.get(
        "https://ecommerceflutter2.runasp.net/api/Product/all",
      );
      return ProductModel.fromJson(response.data);
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }
}
