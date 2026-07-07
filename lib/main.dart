import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/student_dashboard.dart';
import 'screens/teacher_dashboard.dart';
import 'screens/admin_dashboard.dart';

// ══════════════════════════════════════════════════════════
//  AulaVirtual — main.dart
//  Evidencia: GA7-220501096-AA3-EV01
//  Aprendiz:  Juan Alejandro Castañeda Muñoz
// ══════════════════════════════════════════════════════════

void main() {
  runApp(const AulaVirtualApp());
}

class AulaVirtualApp extends StatelessWidget {
  const AulaVirtualApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AulaVirtual',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/welcome',
      routes: {
        '/welcome':            (_) => const WelcomeScreen(),
        '/login':              (_) => const LoginScreen(),
        '/register':           (_) => const RegisterScreen(),
        '/dashboard/student':  (_) => const StudentDashboard(),
        '/dashboard/teacher':  (_) => const TeacherDashboard(),
        '/dashboard/admin':    (_) => const AdminDashboard(),
      },
    );
  }
}
