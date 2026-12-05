import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../widgets/nova_widgets.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NovaHeader(),
      endDrawer: const NovaDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const NovaTitle(linea1: 'FORJA TU', linea2: 'DESTINO', fontSize: 34),
            const SizedBox(height: 8),
            const Text('Entrena. Mejora. Repite.', style: TextStyle(color: AppTheme.cyan, fontSize: 16)),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=600',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem('15+', 'Programas'),
                _StatItem('10+', 'Expertos'),
                _StatItem('24/7', 'Disponible'),
              ],
            ),
            const Spacer(),
            GradientButton(
              text: 'COMENZAR',
              onPressed: () => Navigator.pushNamed(context, '/planes'),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppTheme.purple),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => Navigator.pushNamed(context, '/login'),
                child: const Text('INICIAR SESIÓN', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String num, label;
  const _StatItem(this.num, this.label);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(num, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.cyan)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.white60)),
      ],
    );
  }
}