import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_view_model.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_text_field.dart';


class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final viewModel = context.read<AuthViewModel>();
    final success = await viewModel.register(
      _nameController.text,
      _emailController.text,
      _passwordController.text,
    );
    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Usuario registrado')));
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(viewModel.errorMessage ?? 'Error al registrarse')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(24),
              sliver: SliverToBoxAdapter(
                child: Card(
                  elevation: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Consumer<AuthViewModel>(
                        builder: (context, viewModel, child) {
                          return Column(
                            children: [
                              const AuthHeader.register(),
                              const SizedBox(height: 28),
                              AuthTextField(
                                controller: _nameController,
                                label: 'Nombre',
                                icon: Icons.person_rounded,
                                validator: (value) => value == null || value.trim().isEmpty ? 'Nombre requerido' : null,
                              ),
                              const SizedBox(height: 16),
                              AuthTextField(
                                controller: _emailController,
                                label: 'Correo electrónico',
                                icon: Icons.email_rounded,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) => value == null || !value.contains('@') ? 'Correo inválido' : null,
                              ),
                              const SizedBox(height: 16),
                              AuthTextField.password(
                                controller: _passwordController,
                                validator: (value) => value == null || value.length < 6 ? 'Mínimo 6 caracteres' : null,
                              ),
                              const SizedBox(height: 24),
                              FilledButton.icon(
                                onPressed: viewModel.isLoading ? null : _submit,
                                icon: const Icon(Icons.person_add_alt_1_rounded),
                                label: const Text('Crear cuenta'),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
