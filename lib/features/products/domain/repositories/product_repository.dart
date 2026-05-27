import '../../../../core/utils/result.dart';
import '../entities/product_entity.dart';

abstract class ProductRepository {
  Future<Result<List<ProductEntity>>> getProducts();
  Future<Result<void>> createProduct(ProductEntity product);
  Future<Result<void>> updateProduct(ProductEntity product);
  Future<Result<void>> deleteProduct(int id);
}
