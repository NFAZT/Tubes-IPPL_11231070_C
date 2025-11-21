import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  final Function(String username, String email, String password) onRegister;
  final Function() onNavigateToLogin;

  const RegisterPage({
    Key? key,
    required this.onRegister,
    required this.onNavigateToLogin,
  }) : super(key: key);

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  String? _error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      appBar: AppBar(
        backgroundColor: const Color(0xFF020617),
        title: const Text('Buat Akun Baru', style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFFF97316), Color(0xFFEA580C)],
                ),
              ),
              child: const Icon(Icons.scale, color: Colors.white, size: 40),
            ),
            const SizedBox(height: 16),
            const Text(
              'Daftar untuk menggunakan HAI - Hukum AI',
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            const SizedBox(height: 8),
            const Text(
              'Masukkan informasi Anda untuk membuat akun',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),
            // Username Field
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(
                hintText: 'Pilih username',
                filled: true,
                fillColor: const Color.fromARGB(255, 253, 253, 253),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Email Field
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                hintText: 'email@example.com',
                filled: true,
                fillColor: const Color.fromARGB(255, 251, 251, 251),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Password Field
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Buat password',
                filled: true,
                fillColor: const Color.fromARGB(255, 255, 255, 255),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Confirm Password Field
            TextField(
              controller: _confirmPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Ketik ulang password',
                filled: true,
                fillColor: const Color.fromARGB(255, 251, 251, 251),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Register Button
            ElevatedButton(
              onPressed: () {
                widget.onRegister(
                  _usernameController.text,
                  _emailController.text,
                  _passwordController.text,
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: const Color(0xFFF97316),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Daftar', style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
            const SizedBox(height: 16),
            // Back to Login
            TextButton(
              onPressed: widget.onNavigateToLogin,
              child: const Text('Sudah punya akun? Masuk di sini',
                  style: TextStyle(color: Colors.orange)),
            ),
          ],
        ),
      ),
    );
  }
}