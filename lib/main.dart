import 'package:flutter/material.dart';
import 'config/app_theme.dart';
import 'screens/public/inicio_screen.dart';
import 'screens/auth/registro_screen.dart';
import 'screens/auth/registro_exitoso_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/cliente/cliente_screen.dart';
import 'screens/public/planes_screen.dart';
import 'screens/staff/recepcion_screen.dart';
import 'screens/staff/dashboard_screen.dart';
import 'screens/public/solicitud_screen.dart';

void main() => runApp(const NovaGymApp());

class NovaGymApp extends StatelessWidget {
  const NovaGymApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NovaGym',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      builder: (context, child) {
        return Container(
          decoration: const BoxDecoration(
            gradient: AppTheme.bgGradient,
          ),
          child: child,
        );
      },
      initialRoute: '/',
      routes: {
        '/': (_) => const InicioScreen(),
        '/registro': (_) => const RegistroScreen(),
        '/registro-exitoso': (_) => const RegistroExitosoScreen(),
        '/login': (_) => const LoginScreen(),
        '/cliente': (_) => const ClienteScreen(),
        '/planes': (_) => const PlanesScreen(),
        '/recepcion': (_) => const RecepcionScreen(),
        '/dashboard': (_) => const DashboardScreen(),
        '/solicitud': (_) => const SolicitudScreen(),
      },
    );
  }
}