import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../data/local_db.dart';
import '../../widgets/nova_widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NovaHeader(),
      endDrawer: const NovaDrawer(),
      bottomNavigationBar: const NovaBottomNav(currentIndex: 2),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: NovaTitle(linea1: 'VAMOS CON TODO,', linea2: 'USUARIO!', fontSize: 26),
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
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _DashBox('${LocalDB.ingresosHoy}', 'Días seguidos')),
              const SizedBox(width: 12),
              const Expanded(child: _DashBox('06 / 12', 'Metas cumplidas')),
            ],
          ),
          const SizedBox(height: 18),
          const Text('CLIENTES DE HOY', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Card(
            color: AppTheme.cardDark,
            child: ListTile(
              leading: Icon(Icons.check_circle, color: AppTheme.cyan),
              title: Text('12 Completados'),
              subtitle: Text('Cumplimiento 85%'),
            ),
          ),
          const Card(
            color: AppTheme.cardDark,
            child: ListTile(
              leading: Icon(Icons.bar_chart, color: AppTheme.purple),
              title: Text('ESTADÍSTICAS'),
              subtitle: Text('Mes y Ciclo'),
            ),
          ),
          const SizedBox(height: 14),
          GradientButton(
            text: '¡ÚNETE A NUESTRAS CLASES!',
            onPressed: () => Navigator.pushNamed(context, '/recepcion'),
          ),
        ],
      ),
    );
  }
}

class _DashBox extends StatelessWidget {
  final String val, lbl;
  const _DashBox(this.val, this.lbl);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppTheme.cardDark, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Text(val, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppTheme.cyan)),
          Text(lbl, style: const TextStyle(fontSize: 12, color: Colors.white60)),
        ],
      ),
    );
  }
}