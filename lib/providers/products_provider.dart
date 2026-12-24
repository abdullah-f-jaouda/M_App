import 'package:flutter/foundation.dart';

import '../models/product.dart';
import '../services/product_service.dart';

class ProductsProvider extends ChangeNotifier {
  ProductsProvider(this._service);
  final ProductService _service;
  List<Product> products = [];
  bool loading = false;
  bool detailsLoading = false;
  String? error;
  String? detailsError;
  Product? selectedProduct;
  int? _detailRequest;

  Future<void> loadProducts() async {
    if (loading) return;
    loading = true;
    error = null;
    notifyListeners();
    try {
      products = await _service.getProducts();
    } catch (_) {
      error = 'api_error';
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> loadDetails(int id) async {
    _detailRequest = id;
    selectedProduct = null;
    detailsLoading = true;
    detailsError = null;
    notifyListeners();
    try {
      final product = await _service.getProduct(id);
      if (_detailRequest == id) selectedProduct = product;
    } catch (_) {
      if (_detailRequest == id) detailsError = 'api_error';
    } finally {
      if (_detailRequest == id) {
        detailsLoading = false;
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }
}
