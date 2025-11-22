import 'package:dio/dio.dart';
import 'package:flutter_application_13/models/auth_model.dart';

class AuthService {
  static Dio dio = Dio();
  static Future<AuthModel> Login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://ecommerceflutter2.runasp.net/api/Customer/login",

        data: {"email": email, "password": password},
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }

  static Future<AuthModel> SignUp({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      Response response = await dio.post(
        "https://ecommerceflutter2.runasp.net/api/Customer/signup",

        data: {
          "name": name,
          "email": email,
          "password": password,
          "contact": phone,
        },
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }
}
