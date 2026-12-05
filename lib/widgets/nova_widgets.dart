import 'package:flutter/material.dart';
import '../config/app_theme.dart';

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

  @override
  Widget build(BuildContext context) {
    final rutas = [
      {'titulo': 'Inicio', 'ruta': '/'},
      {'titulo': 'Crear cuenta', 'ruta': '/registro'},
      {'titulo': 'Registro exitoso', 'ruta': '/registro-exitoso'},
      {'titulo': 'Iniciar sesión', 'ruta': '/login'},
      {'titulo': 'Portal del cliente', 'ruta': '/cliente'},
      {'titulo': 'Planes de membresía', 'ruta': '/planes'},
      {'titulo': 'Recepción', 'ruta': '/recepcion'},
      {'titulo': 'Dashboard', 'ruta': '/dashboard'},
      {'titulo': 'Radicar solicitud', 'ruta': '/solicitud'},
    ];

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
                    Navigator.pop(context); // Cierra el menú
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

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      backgroundColor: AppTheme.cardDark,
      selectedItemColor: AppTheme.pink,
      unselectedItemColor: Colors.white54,
      type: BottomNavigationBarType.fixed,
      onTap: (i) {
        if (i == 0) Navigator.pushReplacementNamed(context, '/cliente');
        if (i == 1) Navigator.pushReplacementNamed(context, '/planes');
        if (i == 2) Navigator.pushReplacementNamed(context, '/dashboard');
        if (i == 3) Navigator.pushReplacementNamed(context, '/recepcion');
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
        BottomNavigationBarItem(icon: Icon(Icons.card_membership), label: 'Planes'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Staff'),
        BottomNavigationBarItem(icon: Icon(Icons.point_of_sale), label: 'Recepción'),
      ],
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