import 'package:flutter/material.dart';
import 'package:animations/animations.dart';
import 'home_page.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'password_recovery_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HAI - Hukum AI',
      initialRoute: '/', // Halaman utama
      routes: {
        '/': (context) => HomePage(),
        '/login': (context) => LoginPage(
          onLogin: (username, password) {

          },
          onNavigateToRegister: () {
            Navigator.pushNamed(context, '/register');
          },
          onNavigateToRecovery: () {
            Navigator.pushNamed(context, '/password-recovery');
          },
          onContinueWithoutLogin: () {
            // Tetap sebagai guest
            Navigator.pushNamed(context, '/');
          },
        ),
        '/register': (context) => RegisterPage(
          onRegister: (username, email, password) {
            
          },
          onNavigateToLogin: () {
            Navigator.pushNamed(context, '/login');
          },
        ),
        '/password-recovery': (context) => PasswordRecoveryPage(
          onBack: () {
            Navigator.pop(context);
          },
          onSubmit: (email) {
            print('Kirim tautan reset ke: $email');
            
          },
        ),
      },
    );
  }
}