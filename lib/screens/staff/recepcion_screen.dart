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
  final List<String> _planes = ['Personal - \$80.000', 'Estrella - \$220.000', 'Anual - \$780.000'];
  String _planPago = 'Personal - \$80.000';
  String _filtro = '';
  int? _indiceEditando;
  String? _nombreOriginalEditando;

  @override
  void dispose() {
    _clienteCtrl.dispose();
    super.dispose();
  }

  void _limpiarFormulario() {
    setState(() {
      _indiceEditando = null;
      _nombreOriginalEditando = null;
      _clienteCtrl.clear();
      _planPago = _planes.first;
    });
  }

  void _guardarPago() {
    final cliente = _clienteCtrl.text.trim();
    if (cliente.isEmpty) return;

    final partes = _planPago.split(' - ');
    final nuevoPago = {
      'cliente': cliente,
      'plan': partes[0],
      'monto': partes.length > 1 ? partes[1] : '',
    };

    final estabaEditando = _indiceEditando != null;

    setState(() {
      if (estabaEditando &&
          _indiceEditando! >= 0 &&
          _indiceEditando! < LocalDB.historialPagos.length) {
        LocalDB.historialPagos[_indiceEditando!] = nuevoPago;
        _indiceEditando = null;
        _nombreOriginalEditando = null;
      } else {
        LocalDB.ingresosHoy++;
        LocalDB.historialPagos.insert(0, nuevoPago);
      }
      _clienteCtrl.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          estabaEditando ? 'Registro actualizado para $cliente' : 'Pago guardado para $cliente',
        ),
      ),
    );
  }

  void _abrirModalNuevoCliente() {
    final nombreCtrl = TextEditingController();
    final correoCtrl = TextEditingController();
    String planSeleccionado = _planes.first;
    bool registrarPagoInicial = true;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          backgroundColor: AppTheme.cardDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: AppTheme.purple),
          ),
          title: const Text(
            'NUEVO CLIENTE',
            style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.cyan, fontSize: 18),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nombreCtrl,
                  decoration: const InputDecoration(hintText: 'Nombre completo'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: correoCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(hintText: 'Correo electrónico (opcional)'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: planSeleccionado,
                  dropdownColor: AppTheme.cardDark,
                  items: _planes
                      .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setModalState(() => planSeleccionado = v);
                  },
                ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  activeColor: AppTheme.cyan,
                  title: const Text('Registrar primer pago ahora', style: TextStyle(fontSize: 13)),
                  value: registrarPagoInicial,
                  onChanged: (v) => setModalState(() => registrarPagoInicial = v ?? true),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar', style: TextStyle(color: Colors.white60)),
            ),
            TextButton(
              onPressed: () {
                final nombre = nombreCtrl.text.trim();
                if (nombre.isEmpty) return;

                final partes = planSeleccionado.split(' - ');

                setState(() {
                  _indiceEditando = null;
                  _nombreOriginalEditando = null;
                  _clienteCtrl.text = nombre;
                  _planPago = planSeleccionado;

                  if (registrarPagoInicial) {
                    LocalDB.ingresosHoy++;
                    LocalDB.historialPagos.insert(0, {
                      'cliente': nombre,
                      'plan': partes[0],
                      'monto': partes.length > 1 ? partes[1] : '',
                    });
                  }
                });

                Navigator.pop(ctx);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      registrarPagoInicial
                          ? 'Cliente $nombre registrado con pago inicial'
                          : 'Cliente $nombre listo para registrar pago',
                    ),
                  ),
                );
              },
              child: const Text('Guardar', style: TextStyle(color: AppTheme.pink, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  void _iniciarEdicion(Map<String, String> item) {
    final indexReal = LocalDB.historialPagos.indexOf(item);
    if (indexReal == -1) return;

    final planCoincidente = _planes.firstWhere(
      (p) => p.startsWith('${item['plan']} -'),
      orElse: () => _planes.first,
    );

    final nombreActual = item['cliente'] ?? '';

    setState(() {
      _indiceEditando = indexReal;
      _nombreOriginalEditando = nombreActual;
      _clienteCtrl.text = nombreActual;
      _planPago = planCoincidente;
    });
  }

  void _eliminarPago(Map<String, String> item) {
    final indexReal = LocalDB.historialPagos.indexOf(item);
    if (indexReal == -1) return;

    setState(() {
      LocalDB.historialPagos.removeAt(indexReal);
      if (_indiceEditando == indexReal) {
        _indiceEditando = null;
        _nombreOriginalEditando = null;
        _clienteCtrl.clear();
      } else if (_indiceEditando != null && _indiceEditando! > indexReal) {
        _indiceEditando = _indiceEditando! - 1;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Pago de ${item['cliente']} eliminado')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final listaFiltrada = LocalDB.historialPagos
        .where((p) => (p['cliente'] ?? '').toLowerCase().contains(_filtro.toLowerCase()))
        .toList();

    final estaEditando = _indiceEditando != null;

    return Scaffold(
      appBar: const NovaHeader(),
      endDrawer: const NovaDrawer(),
      bottomNavigationBar: const NovaBottomNav(currentIndex: 3),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: NovaTitle(linea1: 'CADA INGRESO', linea2: 'CUENTA', fontSize: 26),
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
          const SizedBox(height: 12),
          TextField(
            onChanged: (v) => setState(() => _filtro = v),
            decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Buscar cliente...'),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                estaEditando ? 'EDITAR PAGO Y CLIENTE' : 'REGISTRAR PAGO',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              if (estaEditando)
                TextButton(
                  onPressed: _limpiarFormulario,
                  child: const Text('Cancelar', style: TextStyle(color: AppTheme.pink)),
                )
              else
                TextButton.icon(
                  onPressed: _abrirModalNuevoCliente,
                  icon: const Icon(Icons.person_add_alt_1, size: 18, color: AppTheme.cyan),
                  label: const Text('Nuevo cliente', style: TextStyle(color: AppTheme.cyan)),
                ),
            ],
          ),
          if (estaEditando) ...[
            const SizedBox(height: 4),
            Text(
              'Editando a: ${_nombreOriginalEditando ?? ''}',
              style: const TextStyle(fontSize: 12, color: AppTheme.cyan),
            ),
          ],
          const SizedBox(height: 8),
          TextField(
            controller: _clienteCtrl,
            decoration: const InputDecoration(hintText: 'Nombre del cliente'),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _planPago,
            dropdownColor: AppTheme.cardDark,
            items: _planes
                .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _planPago = v);
            },
          ),
          const SizedBox(height: 10),
          GradientButton(
            text: estaEditando ? 'Actualizar pago' : 'Confirmar pago',
            onPressed: _guardarPago,
          ),
          const SizedBox(height: 20),
          const Text('CLIENTES Y ÚLTIMOS PAGOS', style: TextStyle(fontWeight: FontWeight.bold)),
          ...listaFiltrada.map(
            (item) => ListTile(
              title: Text(item['cliente'] ?? ''),
              subtitle: Text('Plan ${item['plan'] ?? ''}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    item['monto'] ?? '',
                    style: const TextStyle(color: AppTheme.cyan, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    tooltip: 'Editar pago',
                    icon: const Icon(Icons.edit, size: 20, color: AppTheme.cyan),
                    onPressed: () => _iniciarEdicion(item),
                  ),
                  IconButton(
                    tooltip: 'Eliminar pago',
                    icon: const Icon(Icons.delete_outline, size: 20, color: AppTheme.pink),
                    onPressed: () => _eliminarPago(item),
                  ),
                ],
              ),
              onTap: () {
                if (!estaEditando) {
                  _clienteCtrl.text = item['cliente'] ?? '';
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}