import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../data/local_db.dart';
import '../../widgets/nova_widgets.dart';

class ClienteScreen extends StatefulWidget {
  const ClienteScreen({super.key});

  @override
  State<ClienteScreen> createState() => _ClienteScreenState();
}

class _ClienteScreenState extends State<ClienteScreen> {
  final List<String> _rutinas = ['Pierna', 'Espalda', 'Pecho', 'Hombro y Brazo', 'Cardio HIIT'];

  void _registrarEntrenamiento() {
    final user = LocalDB.sesionActual;
    if (user == null) return;

    setState(() {
      if (user.diasEntrenados < 6) user.diasEntrenados++;
      user.caloriasQuemadas += 280;
      final siguienteRutina = _rutinas[user.asistencias.length % _rutinas.length];
      user.asistencias.insert(0, '$siguienteRutina (Hoy)');
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('¡Entrenamiento registrado! +280 KCAL')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = LocalDB.sesionActual;
    final nombre = user?.nombre ?? 'USUARIO';
    final plan = user?.plan ?? 'Sin plan activo';
    final dias = user?.diasEntrenados ?? 1;
    final kcal = user?.caloriasQuemadas ?? 155;
    final asistencias = user?.asistencias ?? ['Pierna', 'Espalda', 'Pecho'];

    return Scaffold(
      appBar: const NovaHeader(),
      endDrawer: const NovaDrawer(),
      bottomNavigationBar: const NovaBottomNav(currentIndex: 0),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: NovaTitle(linea1: '¡HOLA,', linea2: '$nombre!'),
              ),
              IconButton(
                tooltip: 'Cerrar sesión',
                icon: const Icon(Icons.logout, color: AppTheme.pink),
                onPressed: () {
                  LocalDB.logout();
                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.cardDark,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.purple),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Plan activo: $plan', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/planes'),
                  child: const Text('Cambiar', style: TextStyle(color: AppTheme.cyan)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppTheme.cardDark, borderRadius: BorderRadius.circular(14)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('ENTRENAMIENTO DE HOY', style: TextStyle(color: AppTheme.cyan, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                const Text('FUERZA Y RESISTENCIA • 60 MIN', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                GradientButton(
                  text: 'Completar entrenamiento de hoy',
                  onPressed: _registrarEntrenamiento,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text('TU ENTRENAMIENTO AL DÍA', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: _MetricCard('$dias/6 DÍAS', 'Completados')),
              const SizedBox(width: 12),
              Expanded(child: _MetricCard('$kcal KCAL', 'Quemadas')),
            ],
          ),
          const SizedBox(height: 18),
          const Text('ÚLTIMAS ASISTENCIAS', style: TextStyle(fontWeight: FontWeight.bold)),
          ...asistencias.map((a) => ListTile(
                dense: true,
                leading: const Icon(Icons.check_circle, size: 16, color: AppTheme.cyan),
                title: Text(a),
              )),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title, sub;
  const _MetricCard(this.title, this.sub);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppTheme.cardDark, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.cyan)),
          Text(sub, style: const TextStyle(fontSize: 12, color: Colors.white60)),
        ],
      ),
    );
  }
}