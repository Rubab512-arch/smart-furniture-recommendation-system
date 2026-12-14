
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      'https://dummyjson.com/products/category/furniture';

  static Future<List<Map<String, dynamic>>> fetchFurniture() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final List products = data['products'];

        return products
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
      } else {
        throw Exception('Failed to load furniture');
      }
    } catch (e) {
      throw Exception('API Error: $e');
    }
  }
}
