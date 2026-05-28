import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:actividad_1/core/navigation/app_routes.dart';
import 'package:actividad_1/features/user/presentation/providers/user_provider.dart';
import 'package:actividad_1/core/widgets/dark_input_field.dart';

const Color _backgroundColor = Color(0xFF0F1115);
const Color _primaryOrange = Color(0xFFEB4D25);
const Color _textColor = Colors.white;
const Color _mutedTextColor = Color(0xFF7A8194);

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _loginFormKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _loginFormKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _primaryOrange,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: _primaryOrange.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.directions_car_outlined, color: Colors.white, size: 32),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'AutoElite',
                      style: TextStyle(
                        color: _textColor,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Gestión de concesionaria',
                      style: TextStyle(color: _mutedTextColor, fontSize: 16),
                    ),
                    const SizedBox(height: 48),

                    DarkInputField(
                      controller: _emailController,
                      label: 'CORREO ELECTRÓNICO',
                      hint: 'hola@autoelite.com',
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) => value!.isEmpty ? 'Ingresa tu email' : null,
                    ),
                    const SizedBox(height: 20),
                    DarkInputField(
                      controller: _passwordController,
                      label: 'CONTRASEÑA',
                      hint: '••••••••',
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                          color: _mutedTextColor,
                        ),
                        onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                      ),
                      validator: (value) => value!.isEmpty ? 'Ingresa tu contraseña' : null,
                    ),

                    const SizedBox(height: 40),

                    provider.uiState.isLoading
                        ? const CircularProgressIndicator(color: _primaryOrange)
                        : Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: _primaryOrange.withOpacity(0.25),
                            blurRadius: 15,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryOrange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () async {
                          if (!_loginFormKey.currentState!.validate()) return;
                          final success = await provider.login(
                            _emailController.text,
                            _passwordController.text,
                          );
                          if (success && mounted) {
                            Navigator.pushReplacementNamed(context, AppRoutes.cars);
                          } else if (provider.uiState.errorMessage != null && mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(provider.uiState.errorMessage!)),
                            );
                          }
                        },
                        child: const Text('Iniciar sesión', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ),

                    const SizedBox(height: 32),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('¿No tienes cuenta? ', style: TextStyle(color: _mutedTextColor)),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, AppRoutes.register);
                          },
                          child: const Text(
                            'Regístrate',
                            style: TextStyle(color: _primaryOrange, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}