import '../../../../core/utils/result.dart';
import '../repositories/product_repository.dart';

class DeleteProductUseCase {
  final ProductRepository repository;

  const DeleteProductUseCase({required this.repository});

  Future<Result<void>> call(int id) => repository.deleteProduct(id);
}
