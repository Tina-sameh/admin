import 'package:admin/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'screens/admin_shell.dart';

void main() {
  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin Panel - Doctor Booking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Cairo',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A0E1A),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const AdminLoginScreen(),
    );
  }
}
