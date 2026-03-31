import 'package:flutter/material.dart';
import 'package:product_muhamadfariedghalib/models/product.dart';
import 'package:product_muhamadfariedghalib/services/api_service.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  list<Product> products = [];
  list<Product> filteredProducts = [];
  bool isLoading = true;
  bool isFilterActive = false;

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

} 
void 