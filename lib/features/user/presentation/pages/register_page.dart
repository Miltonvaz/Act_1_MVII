import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:actividad_1/features/user/presentation/providers/user_provider.dart';
import 'package:actividad_1/features/user/domain/entities/client_entity.dart';

import '../../../../core/widgets/dark_input_field.dart';

const Color _backgroundColor = Color(0xFF0F1115);
const Color _primaryOrange = Color(0xFFEB4D25);
const Color _textColor = Colors.white;
const Color _mutedTextColor = Color(0xFF7A8194);

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _registerFormKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _cellphoneController = TextEditingController();
  final _ageController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _cellphoneController.dispose();
    _ageController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Form(
            key: _registerFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Row(
                    children: [
                      Icon(Icons.arrow_back, color: _mutedTextColor, size: 20),
                      SizedBox(width: 8),
                      Text('Volver al login', style: TextStyle(color: _mutedTextColor, fontSize: 16)),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Crear cuenta',
                  style: TextStyle(color: _textColor, fontSize: 36, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Únete al equipo AutoElite',
                  style: TextStyle(color: _mutedTextColor, fontSize: 16),
                ),
                const SizedBox(height: 32),

                Row(
                  children: [
                    Expanded(
                      child: DarkInputField(
                        controller: _nameController,
                        label: 'NOMBRE',
                        validator: (value) => value!.isEmpty ? 'Requerido' : null,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: DarkInputField(
                        controller: _lastNameController,
                        label: 'APELLIDO',
                        validator: (value) => value!.isEmpty ? 'Requerido' : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                DarkInputField(
                  controller: _emailController,
                  label: 'CORREO ELECTRÓNICO',
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) => value!.isEmpty ? 'Ingresa tu email' : null,
                ),
                const SizedBox(height: 20),

                Row(
                  children: [
                    Expanded(
                      child: DarkInputField(
                        controller: _cellphoneController,
                        label: 'TELÉFONO',
                        keyboardType: TextInputType.phone,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: DarkInputField(
                        controller: _ageController,
                        label: 'EDAD',
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                DarkInputField(
                  controller: _passwordController,
                  label: 'CONTRASEÑA',
                  hint: 'Mín. 8 caracteres',
                  obscureText: _obscurePassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                      color: _mutedTextColor,
                    ),
                    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                  ),
                  validator: (value) => value!.isEmpty ? 'Ingresa una contraseña' : null,
                ),

                const SizedBox(height: 40),

                provider.uiState.isLoading
                    ? const Center(child: CircularProgressIndicator(color: _primaryOrange))
                    : SizedBox(
                  width: double.infinity,
                  height: 56,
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
                      if (!_registerFormKey.currentState!.validate()) return;

                      final user = ClientEntity(
                        id: 0,
                        name: _nameController.text,
                        lastName: _lastNameController.text,
                        email: _emailController.text,
                        cellphone: _cellphoneController.text,
                        age: int.tryParse(_ageController.text),
                        password: _passwordController.text,
                      );

                      await provider.createUser(user);

                      if (!mounted) return;
                      if (provider.uiState.errorMessage == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Registro exitoso, inicia sesión')),
                        );
                        Navigator.pop(context);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(provider.uiState.errorMessage!)),
                        );
                      }
                    },
                    child: const Text('Crear cuenta', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}