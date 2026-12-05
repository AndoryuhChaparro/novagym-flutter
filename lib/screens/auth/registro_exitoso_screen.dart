import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../widgets/nova_widgets.dart';

class RegistroExitosoScreen extends StatelessWidget {
  const RegistroExitosoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NovaHeader(showMenu: false),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 34,
              backgroundColor: AppTheme.purple,
              child: Icon(Icons.check, size: 38, color: Colors.white),
            ),
            const SizedBox(height: 24),
            const Text('REGISTRO\nEXITOSO',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
            const SizedBox(height: 10),
            const Text('Tu cuenta ha sido creada correctamente.',
                textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 30),
            GradientButton(
              text: 'Continuar',
              onPressed: () => Navigator.pushReplacementNamed(context, '/cliente'),
            ),
          ],
        ),
      ),
    );
  }
}