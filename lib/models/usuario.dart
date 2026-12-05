class Usuario {
  final String nombre;
  final String email;
  final String password;
  final String plan;

  Usuario({
    required this.nombre,
    required this.email,
    required this.password,
    this.plan = 'Básico',
  });
}