import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

import 'core/utils/app_routes.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/products/domain/entities/product_entity.dart';
import 'features/products/presentation/pages/product_form_page.dart';
import 'features/products/presentation/pages/products_page.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB));

    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'Products Clean Arch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: colorScheme.surface,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
        ),
        cardTheme: CardThemeData(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          margin: EdgeInsets.zero,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
        ),
      ),
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (_) => const LoginPage(),
        AppRoutes.register: (_) => const RegisterPage(),
        AppRoutes.products: (_) => const ProductsPage(),

      },
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.productForm) {
          final product = settings.arguments is ProductEntity ? settings.arguments as ProductEntity : null;
          return MaterialPageRoute(
            builder: (_) => ProductFormPage(product: product),
            settings: settings,
          );
        }
        return MaterialPageRoute(builder: (_) => const LoginPage());
      },
    );
  }
}
