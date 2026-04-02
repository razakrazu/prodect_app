import 'package:api_test_app/model/prodects/prodect_model.dart';
import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio(BaseOptions(baseUrl: "https://dummyjson.com/"));

  Future<List<ProductModel>> fetchProducts({
    int limit = 10,
    int skip = 0,
    String query = '',
  }) async {
    try {
      Response response;

      if (query.isEmpty) {
        response = await dio.get(
          "products",
          queryParameters: {"limit": limit, "skip": skip},
        );
      } else {
        response = await dio.get(
          "products/search",
          queryParameters: {"q": query},
        );
      }

      final List list = response.data['products'];

      return list.map((e) => ProductModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception("API ERROR");
    }
  }
}
