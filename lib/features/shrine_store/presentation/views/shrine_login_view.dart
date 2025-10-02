import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/core/theme/theme_extensions.dart';
import 'package:provider/provider.dart';
import '../providers/shrine_provider.dart';

class ShrineLoginView extends StatefulWidget {
  const ShrineLoginView({super.key});

  @override
  State<ShrineLoginView> createState() => _ShrineLoginViewState();
}

class _ShrineLoginViewState extends State<ShrineLoginView> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final shrineProvider = context.read<ShrineProvider>();
    final ok = await shrineProvider.login(
      username: _usernameCtrl.text.trim(),
      password: _passwordCtrl.text,
    );
    if (!mounted) return; // avoid using context after async gap
    setState(() => _loading = false);

    if (ok) {
      // Navigate back to shrine store view
      context.go(AppConstants.shrineStoreRoute);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login failed - check credentials')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shrine Store - Login'),
        backgroundColor: context.colors.inversePrimary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Decorative image above the text fields. If the asset is
                      // missing, show a fallback icon so the UI doesn't break.
                      SizedBox(
                        height: 96,
                        child: Center(
                          child: Image.asset(
                            'lib/features/shrine_store/assets/diamond.png',
                            width: 72,
                            height: 72,
                            fit: BoxFit.contain,
                            errorBuilder: (ctx, error, stackTrace) => Icon(
                              Icons.star,
                              size: 72,
                              color: Theme.of(ctx).colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppConstants.smallPadding),
                      TextFormField(
                        controller: _usernameCtrl,
                        decoration: const InputDecoration(labelText: 'Usuario'),
                        validator: (v) => (v == null || v.isEmpty) ? 'Ingrese usuario' : null,
                      ),
                      const SizedBox(height: AppConstants.smallPadding),
                      TextFormField(
                        controller: _passwordCtrl,
                        decoration: const InputDecoration(labelText: 'Contraseña'),
                        obscureText: true,
                        validator: (v) => (v == null || v.isEmpty) ? 'Ingrese contraseña' : null,
                      ),
                      const SizedBox(height: AppConstants.largePadding),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _loading ? null : _submit,
                          child: _loading ? const CircularProgressIndicator() : const Text('Iniciar sesión'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
