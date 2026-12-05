import 'package:flutter/material.dart';
import '../../config/app_theme.dart';
import '../../data/local_db.dart';
import '../../widgets/nova_widgets.dart';

class RecepcionScreen extends StatefulWidget {
  const RecepcionScreen({super.key});

  @override
  State<RecepcionScreen> createState() => _RecepcionScreenState();
}

class _RecepcionScreenState extends State<RecepcionScreen> {
  final _clienteCtrl = TextEditingController(text: 'Kevin G.');
  String _planPago = 'Personal - \$80.000';
  String _filtro = '';

  @override
  Widget build(BuildContext context) {
    final listaFiltrada = LocalDB.historialPagos
        .where((p) => p['cliente']!.toLowerCase().contains(_filtro.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: const NovaHeader(),
      endDrawer: const NovaDrawer(),
      bottomNavigationBar: const NovaBottomNav(currentIndex: 3),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const NovaTitle(linea1: 'CADA INGRESO', linea2: 'CUENTA', fontSize: 26),
          const SizedBox(height: 12),
          TextField(
            onChanged: (v) => setState(() => _filtro = v),
            decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Buscar cliente...'),
          ),
          const SizedBox(height: 16),
          const Text('REGISTRAR PAGO', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(
            controller: _clienteCtrl,
            decoration: const InputDecoration(hintText: 'Nombre del cliente'),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _planPago,
            dropdownColor: AppTheme.cardDark,
            items: ['Personal - \$80.000', 'Estrella - \$220.000', 'Anual - \$780.000']
                .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                .toList(),
            onChanged: (v) => setState(() => _planPago = v!),
          ),
          const SizedBox(height: 10),
          GradientButton(
            text: 'Confirmar pago',
            onPressed: () {
              if (_clienteCtrl.text.trim().isEmpty) return;
              final partes = _planPago.split(' - ');
              setState(() {
                LocalDB.ingresosHoy++;
                LocalDB.historialPagos.insert(0, {
                  'cliente': _clienteCtrl.text.trim(),
                  'plan': partes[0],
                  'monto': partes[1],
                });
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Pago de ${partes[1]} registrado para ${_clienteCtrl.text}')),
              );
            },
          ),
          const SizedBox(height: 20),
          const Text('CLIENTES Y ÚLTIMOS PAGOS', style: TextStyle(fontWeight: FontWeight.bold)),
          ...listaFiltrada.map((item) => ListTile(
                title: Text(item['cliente']!),
                subtitle: Text('Plan ${item['plan']}'),
                trailing: Text(item['monto']!, style: const TextStyle(color: AppTheme.cyan, fontWeight: FontWeight.bold)),
                onTap: () => _clienteCtrl.text = item['cliente']!,
              )),
        ],
      ),
    );
  }
}