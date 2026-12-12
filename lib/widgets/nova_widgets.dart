import 'package:flutter/material.dart';
import '../config/app_theme.dart';
import '../data/local_db.dart';

class NovaHeader extends StatelessWidget implements PreferredSizeWidget {
  final bool showMenu;
  const NovaHeader({super.key, this.showMenu = true});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Image.asset(
          'assets/logo_novagym.png',
          height: 36,
          fit: BoxFit.contain,
        ),
      ),
      actions: showMenu
          ? [
              Builder(
                builder: (ctx) => IconButton(
                  icon: const Icon(Icons.menu, color: Colors.white),
                  onPressed: () => Scaffold.of(ctx).openEndDrawer(),
                ),
              ),
            ]
          : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class NovaDrawer extends StatelessWidget {
  const NovaDrawer({super.key});

  String _obtenerRolActual() {
    final user = LocalDB.sesionActual;
    if (user == null) return 'invitado';

    final dynamic rawRol = (user as dynamic).rol;
    final texto = (rawRol ?? 'cliente').toString().toLowerCase().trim();

    if (texto.contains('recep')) return 'recepcion';
    if (texto.contains('coach') || texto.contains('staff') || texto.contains('admin')) {
      return 'staff';
    }
    return 'cliente';
  }

  @override
  Widget build(BuildContext context) {
    final rol = _obtenerRolActual();

    List rutas = [];
    if (rol == 'invitado') {
      rutas = [
        {'titulo': 'Inicio', 'ruta': '/'},
        {'titulo': 'Crear cuenta', 'ruta': '/registro'},
        {'titulo': 'Iniciar sesión', 'ruta': '/login'},
        {'titulo': 'Planes de membresía', 'ruta': '/planes'},
        {'titulo': 'Radicar solicitud', 'ruta': '/solicitud'},
      ];
    } else if (rol == 'recepcion') {
      rutas = [
        {'titulo': 'Recepción', 'ruta': '/recepcion'},
        {'titulo': 'Dashboard', 'ruta': '/dashboard'},
        {'titulo': 'Planes de membresía', 'ruta': '/planes'},
      ];
    } else if (rol == 'staff') {
      rutas = [
        {'titulo': 'Dashboard', 'ruta': '/dashboard'},
        {'titulo': 'Recepción', 'ruta': '/recepcion'},
        {'titulo': 'Planes de membresía', 'ruta': '/planes'},
      ];
    } else {
      rutas = [
        {'titulo': 'Portal del cliente', 'ruta': '/cliente'},
        {'titulo': 'Planes de membresía', 'ruta': '/planes'},
        {'titulo': 'Radicar solicitud', 'ruta': '/solicitud'},
      ];
    }

    return Drawer(
      backgroundColor: AppTheme.bgDark,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'NAVEGACIÓN NOVAGYM',
              style: TextStyle(
                color: AppTheme.cyan,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ...rutas.map((item) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    item['titulo']!,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacementNamed(context, item['ruta']!);
                  },
                )),
          ],
        ),
      ),
    );
  }
}

class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const GradientButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 46,
      decoration: BoxDecoration(
        gradient: AppTheme.mainGradient,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: onPressed,
        child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class NovaBottomNav extends StatelessWidget {
  final int currentIndex;
  const NovaBottomNav({super.key, required this.currentIndex});

  String _obtenerRolActual() {
    final user = LocalDB.sesionActual;
    if (user == null) return 'invitado';

    final dynamic rawRol = (user as dynamic).rol;
    final texto = (rawRol ?? 'cliente').toString().toLowerCase().trim();

    if (texto.contains('recep')) return 'recepcion';
    if (texto.contains('coach') || texto.contains('staff') || texto.contains('admin')) {
      return 'staff';
    }
    return 'cliente';
  }

  @override
  Widget build(BuildContext context) {
    final rol = _obtenerRolActual();

    List opciones = [];
    if (rol == 'recepcion') {
      opciones = [
        {'label': 'Recepción', 'icon': Icons.point_of_sale, 'ruta': '/recepcion'},
        {'label': 'Staff', 'icon': Icons.bar_chart, 'ruta': '/dashboard'},
        {'label': 'Planes', 'icon': Icons.card_membership, 'ruta': '/planes'},
      ];
    } else if (rol == 'staff') {
      opciones = [
        {'label': 'Staff', 'icon': Icons.bar_chart, 'ruta': '/dashboard'},
        {'label': 'Recepción', 'icon': Icons.point_of_sale, 'ruta': '/recepcion'},
        {'label': 'Planes', 'icon': Icons.card_membership, 'ruta': '/planes'},
      ];
    } else {
      opciones = [
        {'label': 'Inicio', 'icon': Icons.home, 'ruta': '/cliente'},
        {'label': 'Planes', 'icon': Icons.card_membership, 'ruta': '/planes'},
      ];
    }

    final safeIndex = currentIndex < opciones.length ? currentIndex : 0;

    return BottomNavigationBar(
      currentIndex: safeIndex,
      backgroundColor: AppTheme.cardDark,
      selectedItemColor: AppTheme.pink,
      unselectedItemColor: Colors.white54,
      type: BottomNavigationBarType.fixed,
      onTap: (i) {
        final destino = opciones[i]['ruta'] as String;
        Navigator.pushReplacementNamed(context, destino);
      },
      items: opciones
          .map((op) => BottomNavigationBarItem(
                icon: Icon(op['icon'] as IconData),
                label: op['label'] as String,
              ))
          .toList(),
    );
  }
}

class NovaTitle extends StatelessWidget {
  final String linea1;
  final String linea2;
  final double fontSize;

  const NovaTitle({
    super.key,
    required this.linea1,
    required this.linea2,
    this.fontSize = 28,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w900,
          height: 1.1,
        ),
        children: [
          TextSpan(
            text: '$linea1\n',
            style: const TextStyle(color: Colors.white),
          ),
          TextSpan(
            text: linea2,
            style: const TextStyle(color: AppTheme.pink),
          ),
        ],
      ),
    );
  }
}