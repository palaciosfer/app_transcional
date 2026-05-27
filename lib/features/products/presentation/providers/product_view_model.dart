import 'package:flutter/material.dart';

import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/create_product_usecase.dart';
import '../../domain/usecases/delete_product_usecase.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../../domain/usecases/update_product_usecase.dart';

class ProductViewModel extends ChangeNotifier {
  final GetProductsUseCase getProductsUseCase;
  final CreateProductUseCase createProductUseCase;
  final UpdateProductUseCase updateProductUseCase;
  final DeleteProductUseCase deleteProductUseCase;

  bool _isLoading = false;
  String? _errorMessage;
  List<ProductEntity> _products = [];

  ProductViewModel({
    required this.getProductsUseCase,
    required this.createProductUseCase,
    required this.updateProductUseCase,
    required this.deleteProductUseCase,
  });

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<ProductEntity> get products => List.unmodifiable(_products);

  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();

    final result = await getProductsUseCase();
    result.when(
      success: (data) {
        _products = data;
        _errorMessage = null;
      },
      error: (message) => _errorMessage = message,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> saveProduct(ProductEntity product) async {
    _isLoading = true;
    notifyListeners();

    final result = product.id == null
        ? await createProductUseCase(product)
        : await updateProductUseCase(product);

    _isLoading = false;
    final success = result.when(
      success: (_) {
        _errorMessage = null;
        return true;
      },
      error: (message) {
        _errorMessage = message;
        return false;
      },
    );
    notifyListeners();

    if (success) await loadProducts();
    return success;
  }

  Future<bool> deleteProduct(int id) async {
    final result = await deleteProductUseCase(id);
    final success = result.when(
      success: (_) {
        _errorMessage = null;
        return true;
      },
      error: (message) {
        _errorMessage = message;
        return false;
      },
    );
    notifyListeners();

    if (success) await loadProducts();
    return success;
  }
}
