import '../../../../core/utils/result.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class UpdateProductUseCase {
  final ProductRepository repository;

  const UpdateProductUseCase({required this.repository});

  Future<Result<void>> call(ProductEntity product) => repository.updateProduct(product);
}
