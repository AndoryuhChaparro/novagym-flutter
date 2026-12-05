import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../data/local_db.dart';
import '../../widgets/nova_widgets.dart';

class SolicitudScreen extends StatefulWidget {
  const SolicitudScreen({super.key});

  @override
  State<SolicitudScreen> createState() => _SolicitudScreenState();
}

class _SolicitudScreenState extends State<SolicitudScreen> {
  final _nombre = TextEditingController();
  final _correo = TextEditingController();
  String _tipo = 'Petición';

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
            const NovaTitle(linea1: 'RADICAR', linea2: 'PQR'),
            const SizedBox(height: 6),
            const Text('Cuéntanos tu inquietud.', style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 16),
            const Row(
              children: [
                Expanded(child: _BadgeInfo('24h', 'Respuesta')),
                SizedBox(width: 12),
                Expanded(child: _BadgeInfo('100%', 'Seguro')),
              ],
            ),
            const SizedBox(height: 18),
            TextField(controller: _nombre, decoration: const InputDecoration(hintText: 'Escribe tu nombre')),
            const SizedBox(height: 12),
            TextField(controller: _correo, decoration: const InputDecoration(hintText: 'Correo electrónico')),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _tipo,
              dropdownColor: AppTheme.cardDark,
              items: ['Petición', 'Queja', 'Reclamo'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => _tipo = v!),
            ),
            const SizedBox(height: 20),
            GradientButton(
              text: 'Enviar solicitud',
              onPressed: () {
                LocalDB.pqrs.add({'nombre': _nombre.text, 'correo': _correo.text, 'tipo': _tipo});
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Solicitud PQR guardada localmente')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _BadgeInfo extends StatelessWidget {
  final String big, small;
  const _BadgeInfo(this.big, this.small);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppTheme.cardDark, borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          Text(big, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.cyan)),
          Text(small, style: const TextStyle(fontSize: 11, color: Colors.white60)),
        ],
      ),
    );
  }
}