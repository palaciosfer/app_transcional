import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'app.dart';
import 'core/network/api_client.dart';
import 'core/utils/token_storage.dart';
import 'features/auth/data/datasource/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/presentation/providers/auth_view_model.dart';
import 'features/products/data/datasource/product_remote_datasource.dart';
import 'features/products/data/repositories/product_repository_impl.dart';
import 'features/products/domain/usecases/create_product_usecase.dart';
import 'features/products/domain/usecases/delete_product_usecase.dart';
import 'features/products/domain/usecases/get_products_usecase.dart';
import 'features/products/domain/usecases/update_product_usecase.dart';
import 'features/products/presentation/providers/product_view_model.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final httpClient = http.Client();
  const tokenStorage = TokenStorage();
  final apiClient = ApiClient(httpClient: httpClient, tokenStorage: tokenStorage);

  final authRemoteDataSource = AuthRemoteDataSourceImpl(apiClient: apiClient);
  final authRepository = AuthRepositoryImpl(
    remoteDataSource: authRemoteDataSource,
    tokenStorage: tokenStorage,
  );

  final productRemoteDataSource = ProductRemoteDataSourceImpl(apiClient: apiClient);
  final productRepository = ProductRepositoryImpl(remoteDataSource: productRemoteDataSource);



  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => AuthViewModel(
              loginUseCase: LoginUseCase(repository: authRepository),
              registerUseCase: RegisterUseCase(repository: authRepository),
              logoutUseCase: LogoutUseCase(repository: authRepository),
            ),
          ),
          ChangeNotifierProvider(
            create: (_) => ProductViewModel(
              getProductsUseCase: GetProductsUseCase(repository: productRepository),
              createProductUseCase: CreateProductUseCase(repository: productRepository),
              updateProductUseCase: UpdateProductUseCase(repository: productRepository),
              deleteProductUseCase: DeleteProductUseCase(repository: productRepository),
            ),
          ),

        ],
        child: const MyApp(),
      ),
    ),
  );
}
