import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../data/local_db.dart';
import '../../widgets/nova_widgets.dart';

class PlanesScreen extends StatelessWidget {
  const PlanesScreen({super.key});

  void _seleccionarPlan(BuildContext context, String nombrePlan) {
    LocalDB.planSeleccionadoTemporal = nombrePlan;

    if (LocalDB.sesionActual != null) {
      LocalDB.sesionActual!.plan = nombrePlan;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Membresía actualizada a: $nombrePlan')),
      );
      Navigator.pushReplacementNamed(context, '/cliente');
    } else {
      Navigator.pushNamed(context, '/registro');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NovaHeader(),
      endDrawer: const NovaDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const NovaTitle(linea1: 'PLANES DE', linea2: 'MEMBRESÍA'),
          const SizedBox(height: 6),
          const Text('Elige el plan que mejor se adapte a tu objetivo.', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 18),
          _PlanCard(
            titulo: 'PERSONAL',
            precio: '\$80.000',
            beneficios: const ['Acceso completo al gimnasio', 'Asesoría básica', 'Clases grupales'],
            destacado: false,
            onSelect: () => _seleccionarPlan(context, 'Personal - \$80.000'),
          ),
          const SizedBox(height: 14),
          _PlanCard(
            titulo: 'ESTRELLA',
            precio: '\$220.000',
            beneficios: const ['Acceso completo', 'Entrenador personal', 'Clases ilimitadas'],
            destacado: true,
            onSelect: () => _seleccionarPlan(context, 'Estrella - \$220.000'),
          ),
          const SizedBox(height: 14),
          _PlanCard(
            titulo: 'ANUAL',
            precio: '\$780.000',
            beneficios: const ['Acceso ilimitado 12 meses', 'Entrenador personal', 'Descuentos exclusivos'],
            destacado: false,
            onSelect: () => _seleccionarPlan(context, 'Anual - \$780.000'),
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String titulo, precio;
  final List<String> beneficios;
  final bool destacado;
  final VoidCallback onSelect;

  const _PlanCard({
    required this.titulo,
    required this.precio,
    required this.beneficios,
    required this.destacado,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardDark,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: destacado ? AppTheme.pink : Colors.white12,
          width: destacado ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              if (destacado)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: AppTheme.pink, borderRadius: BorderRadius.circular(8)),
                  child: const Text('Más popular', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          Text(precio, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          ...beneficios.map((b) => Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text('✓ $b', style: const TextStyle(color: Colors.white70, fontSize: 13)),
              )),
          const SizedBox(height: 12),
          destacado
              ? GradientButton(text: 'Seleccionar Estrella', onPressed: onSelect)
              : SizedBox(
                  width: double.infinity,
                  height: 42,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppTheme.purple),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: onSelect,
                    child: Text('Seleccionar $titulo', style: const TextStyle(color: Colors.white)),
                  ),
                ),
        ],
      ),
    );
  }
}