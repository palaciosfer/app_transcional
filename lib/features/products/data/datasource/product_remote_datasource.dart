import '../../../../core/network/api_client.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<void> createProduct(ProductModel product);
  Future<void> updateProduct(ProductModel product);
  Future<void> deleteProduct(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final ApiClient apiClient;

  const ProductRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await apiClient.get('/products', protected: true) as List<dynamic>;
    return response
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> createProduct(ProductModel product) async {
    await apiClient.post('/products', body: product.toJson(), protected: true);
  }

  @override
  Future<void> updateProduct(ProductModel product) async {
    await apiClient.put('/products/${product.id}', body: product.toJson(), protected: true);
  }

  @override
  Future<void> deleteProduct(int id) async {
    await apiClient.delete('/products/$id', protected: true);
  }
}
