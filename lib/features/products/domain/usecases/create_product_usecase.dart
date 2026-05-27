import '../../../../core/utils/result.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class CreateProductUseCase {
  final ProductRepository repository;

  const CreateProductUseCase({required this.repository});

  Future<Result<void>> call(ProductEntity product) => repository.createProduct(product);
}
