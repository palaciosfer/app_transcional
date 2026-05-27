import '../../../../core/error/exceptions.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasource/product_remote_datasource.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  const ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Result<List<ProductEntity>>> getProducts() async {
    try {
      final products = await remoteDataSource.getProducts();
      return Success(products);
    } on ServerException catch (exception) {
      return Error(exception.message);
    } catch (_) {
      return const Error('No se pudieron obtener los productos.');
    }
  }

  @override
  Future<Result<void>> createProduct(ProductEntity product) async {
    try {
      await remoteDataSource.createProduct(ProductModel.fromEntity(product));
      return const Success(null);
    } on ServerException catch (exception) {
      return Error(exception.message);
    } catch (_) {
      return const Error('No se pudo crear el producto.');
    }
  }

  @override
  Future<Result<void>> updateProduct(ProductEntity product) async {
    try {
      await remoteDataSource.updateProduct(ProductModel.fromEntity(product));
      return const Success(null);
    } on ServerException catch (exception) {
      return Error(exception.message);
    } catch (_) {
      return const Error('No se pudo actualizar el producto.');
    }
  }

  @override
  Future<Result<void>> deleteProduct(int id) async {
    try {
      await remoteDataSource.deleteProduct(id);
      return const Success(null);
    } on ServerException catch (exception) {
      return Error(exception.message);
    } catch (_) {
      return const Error('No se pudo eliminar el producto.');
    }
  }
}
