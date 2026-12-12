class UsuarioModel {
  final String nombre;
  final String email;
  final String password;
  final String rol;
  String plan;
  int diasEntrenados;
  int caloriasQuemadas;
  List<String> asistencias;

  UsuarioModel({
    required this.nombre,
    required this.email,
    required this.password,
    this.rol = 'Cliente',
    this.plan = 'Personal - \$80.000',
    this.diasEntrenados = 1,
    this.caloriasQuemadas = 155,
    List<String>? asistencias,
  }) : asistencias = asistencias ?? ['Pierna', 'Espalda', 'Pecho'];
}

class LocalDB {
  static final List<UsuarioModel> usuarios = [
    UsuarioModel(
      nombre: 'KEVIN G.',
      email: 'kevin@novagym.com',
      password: '123',
      rol: 'Cliente',
      plan: 'Estrella - \$220.000',
    ),
    UsuarioModel(
      nombre: 'ADMIN STAFF',
      email: 'staff@novagym.com',
      password: '123',
      rol: 'Staff',
    ),
  ];

  static final List pqrs = [];
  static final List historialPagos = [
    {'cliente': 'Kevin G.', 'monto': '\$220.000', 'plan': 'Estrella'},
    {'cliente': 'Camila R.', 'monto': '\$80.000', 'plan': 'Personal'},
    {'cliente': 'Andrés M.', 'monto': '\$780.000', 'plan': 'Anual'},
  ];

  static int ingresosHoy = 12;
  static String planSeleccionadoTemporal = 'Estrella - \$220.000';
  static UsuarioModel? sesionActual;

  static bool registrar(UsuarioModel u) {
    if (usuarios.any((x) => x.email.toLowerCase() == u.email.toLowerCase())) {
      return false;
    }
    usuarios.add(u);
    sesionActual = u;

    if (u.rol.toLowerCase() == 'cliente') {
      final partes = u.plan.split(' - ');
      historialPagos.insert(0, {
        'cliente': u.nombre,
        'plan': partes.isNotEmpty ? partes[0] : u.plan,
        'monto': partes.length > 1 ? partes[1] : '',
      });
      ingresosHoy++;
    }

    return true;
  }

  static UsuarioModel? login(String email, String pass) {
    try {
      final u = usuarios.firstWhere(
        (x) => x.email.toLowerCase() == email.toLowerCase() && x.password == pass,
      );
      sesionActual = u;
      return u;
    } catch (_) {
      return null;
    }
  }

  static void logout() {
    sesionActual = null;
  }
}