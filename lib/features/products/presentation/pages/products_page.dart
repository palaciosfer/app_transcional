import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/app_routes.dart';
import '../../../auth/presentation/providers/auth_view_model.dart';
import '../../domain/entities/product_entity.dart';
import '../providers/product_view_model.dart';
import '../widgets/product_card.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().loadProducts();
    });
  }

  Future<void> _delete(ProductEntity product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar producto'),
        content: Text('¿Deseas eliminar ${product.name}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Eliminar')),
        ],
      ),
    );
    if (confirmed != true || product.id == null || !mounted) return;

    final viewModel = context.read<ProductViewModel>();
    final success = await viewModel.deleteProduct(product.id!);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(success ? 'Producto eliminado' : viewModel.errorMessage ?? 'Error')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Consumer<ProductViewModel>(
        builder: (context, viewModel, child) {
          return CustomScrollView(
            slivers: [
              SliverAppBar.large(
                title: const Text('Productos'),
                actions: [

                  IconButton(
                    tooltip: 'Cerrar sesión',
                    onPressed: () async {
                      await context.read<AuthViewModel>().logout();
                      if (!context.mounted) return;
                      Navigator.pushReplacementNamed(context, AppRoutes.login);
                    },
                    icon: const Icon(Icons.logout_rounded),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [colorScheme.primaryContainer, colorScheme.surface]),
                    ),
                  ),
                ),
              ),
              if (viewModel.isLoading)
                const SliverFillRemaining(child: Center(child: CircularProgressIndicator()))
              else if (viewModel.errorMessage != null)
                SliverFillRemaining(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.error_outline_rounded, size: 64),
                          const SizedBox(height: 12),
                          Text(viewModel.errorMessage!, textAlign: TextAlign.center),
                          const SizedBox(height: 12),
                          FilledButton(onPressed: viewModel.loadProducts, child: const Text('Reintentar')),
                        ],
                      ),
                    ),
                  ),
                )
              else if (viewModel.products.isEmpty)
                  const SliverFillRemaining(child: Center(child: Text('No hay productos registrados.')))
                else
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverGrid.builder(
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 320,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: viewModel.products.length,
                      itemBuilder: (context, index) {
                        final product = viewModel.products[index];
                        return ProductCard(
                          product: product,
                          onEdit: () => Navigator.pushNamed(context, AppRoutes.productForm, arguments: product),
                          onDelete: () => _delete(product),
                        );
                      },
                    ),
                  ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.productForm),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Nuevo'),
      ),
    );
  }
}
