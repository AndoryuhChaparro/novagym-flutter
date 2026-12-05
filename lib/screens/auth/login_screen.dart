import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../data/local_db.dart';
import '../../widgets/nova_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();

  void _entrar() {
    final email = _email.text.trim();
    final pass = _pass.text.trim();

    if (email.isEmpty || pass.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa tu correo y contraseña')),
      );
      return;
    }

    final user = LocalDB.login(email, pass);
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Correo o contraseña incorrectos')),
      );
      return;
    }

    Navigator.pushReplacementNamed(
      context,
      user.rol == 'Staff' ? '/dashboard' : '/cliente',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NovaHeader(),
      endDrawer: const NovaDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const NovaTitle(linea1: 'INICIAR', linea2: 'SESIÓN'),
            const SizedBox(height: 6),
            const Text('Ingresa a tu cuenta para continuar.', style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 16),
            TextField(controller: _email, decoration: const InputDecoration(hintText: 'Correo electrónico')),
            const SizedBox(height: 12),
            TextField(controller: _pass, obscureText: true, decoration: const InputDecoration(hintText: 'Contraseña')),
            const SizedBox(height: 20),
            GradientButton(text: 'Iniciar sesión', onPressed: _entrar),
            const SizedBox(height: 16),
            const Text('Accesos rápidos de prueba:', style: TextStyle(fontSize: 12, color: Colors.white54)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      _email.text = 'kevin@novagym.com';
                      _pass.text = '123';
                    },
                    child: const Text('Demo Cliente', style: TextStyle(fontSize: 12)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      _email.text = 'staff@novagym.com';
                      _pass.text = '123';
                    },
                    child: const Text('Demo Staff', style: TextStyle(fontSize: 12)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/registro'),
                child: const Text('Crear cuenta ¿Aún no tienes cuenta?', style: TextStyle(color: AppTheme.cyan)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}