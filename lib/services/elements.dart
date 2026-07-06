import 'package:dio/dio.dart';
import '../class/category.dart';

class Elements {
  final dio = Dio();
  Future<List<Category>> getHttp({int count = 20}) async {
    String url =
        'https://api.nasa.gov/planetary/apod?api_key=5PFEbf0w3N6crpzGDSRZEAhfg3eOWZJUhNFbMGYI&count=$count';
    final response = await dio.get(url);
    final data = response.data;

    if (data is List) {
      return data.map((e) => Category.fromJson(e)).toList();
    }

    if (data is Map<String, dynamic>) {
      return [Category.fromJson(data)];
    }

    return [];
  }
}
