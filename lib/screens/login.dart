import 'package:flutter/material.dart';
import 'package:poko/screens/activity_list_record.dart';
import 'package:poko/screens/activity_list_execute.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  // Simulated user database - En producción, esto vendría de un servidor
  final Map<String, Map<String, String>> _users = {
    'padre@example.com': {'password': 'password123', 'role': 'padre'},
    'hijo@example.com': {'password': 'password456', 'role': 'hijo'},
  };

  void _login() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Simular un pequeño delay de red
      await Future.delayed(const Duration(seconds: 1));

      final email = _emailController.text;
      final password = _passwordController.text;

      // Validar credenciales
      if (_users.containsKey(email) && _users[email]!['password'] == password) {
        final role = _users[email]!['role']!;

        // Navegar según el rol
        if (role == 'padre') {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const ActivityListRecordScreen(),
            ),
          );
        } else if (role == 'hijo') {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const ActivityExecuteScreen(),
            ),
          );
        }
      } else {
        // Mostrar error
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Email o contraseña incorrectos'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bienvenido a Poko')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, ingresar su correo electrónico';
                  }
                  // Basic email validation
                  if (!value.contains('@')) {
                    return 'Por favor, ingresar un correo electrónico válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Contraseña',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, ingrese su contraseña';
                  }
                  if (value.length < 6) {
                    return 'La contraseña debe tener al menos 6 caracteres de longitud';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24.0),
              ElevatedButton(
                onPressed: _isLoading ? null : _login,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : const Text('Ingresar'),
              ),
              TextButton(
                onPressed: () {
                  // Handle forgot password
                  print('Contraseña olvidada presionada');
                },
                child: const Text('Se olvidó la contraseña?'),
              ),
              TextButton(
                onPressed: () {
                  // Navigate to sign-up screen
                  print('Sign Up pressed');
                },
                child: const Text('No tiene una cuenta? Registrarse aquí'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
