import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../data/local_db.dart';
import '../../widgets/nova_widgets.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _nombre = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _confirmPass = TextEditingController();
  bool _acepto = true;
  String? _planElegido;

  final List<String> _planesDisponibles = [
    'Personal - \$80.000',
    'Estrella - \$220.000',
    'Anual - \$780.000',
  ];

  @override
  void initState() {
    super.initState();
    _planElegido = null;
  }

  @override
  void dispose() {
    _nombre.dispose();
    _email.dispose();
    _pass.dispose();
    _confirmPass.dispose();
    super.dispose();
  }

  void _registrar() {
    if (_nombre.text.trim().isEmpty || _email.text.trim().isEmpty || _pass.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa todos los campos obligatorios')),
      );
      return;
    }
    if (_planElegido == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona una membresía')),
      );
      return;
    }
    if (_pass.text != _confirmPass.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Las contraseñas no coinciden')),
      );
      return;
    }
    if (!_acepto) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Debes aceptar los términos y condiciones')),
      );
      return;
    }

    final ok = LocalDB.registrar(UsuarioModel(
      nombre: _nombre.text.trim().toUpperCase(),
      email: _email.text.trim(),
      password: _pass.text,
      plan: _planElegido!,
    ));

    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ese correo ya está registrado')),
      );
      return;
    }

    Navigator.pushReplacementNamed(context, '/registro-exitoso');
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
            const NovaTitle(linea1: 'CREA TU', linea2: 'CUENTA'),
            const SizedBox(height: 6),
            const Text('Únete a nuestra comunidad.', style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 16),
            TextField(controller: _nombre, decoration: const InputDecoration(hintText: 'Nombre completo')),
            const SizedBox(height: 12),
            TextField(controller: _email, decoration: const InputDecoration(hintText: 'Correo electrónico')),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _planElegido,
              hint: const Text('Selecciona una membresía', style: TextStyle(color: Colors.white54)),
              dropdownColor: AppTheme.cardDark,
              decoration: const InputDecoration(labelText: 'Membresía'),
              items: _planesDisponibles.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
              onChanged: (v) => setState(() => _planElegido = v),
            ),
            const SizedBox(height: 12),
            TextField(controller: _pass, obscureText: true, decoration: const InputDecoration(hintText: 'Contraseña')),
            const SizedBox(height: 12),
            TextField(
              controller: _confirmPass,
              obscureText: true,
              decoration: const InputDecoration(hintText: 'Confirmar contraseña'),
            ),
            CheckboxListTile(
              value: _acepto,
              onChanged: (v) => setState(() => _acepto = v!),
              title: const Text('Acepto los términos y condiciones', style: TextStyle(fontSize: 12)),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),
            GradientButton(text: 'Registrarse', onPressed: _registrar),
          ],
        ),
      ),
    );
  }
}