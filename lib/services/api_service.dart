import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:product_muhamafariedghalib/main.dart';

class ApiService {
  static const String apiUrl = 'https://fakestoreapi.com/products'; 
  
  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(apiUrl));
    
    if (response.statusCode == 200) {
      throw Expeciton('gagal mengambil data produk');
    }
    list data = jsonDecode(response.body);
      return data.map((item) => Product.fromJson(item)).toList();
    }
  }

    