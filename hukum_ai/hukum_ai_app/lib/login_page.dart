import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  final Function(String username, String password) onLogin;
  final Function() onNavigateToRegister;
  final Function() onNavigateToRecovery;
  final Function() onContinueWithoutLogin;

  const LoginPage({
    Key? key,
    required this.onLogin,
    required this.onNavigateToRegister,
    required this.onNavigateToRecovery,
    required this.onContinueWithoutLogin,
  }) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      appBar: AppBar(
        backgroundColor: const Color(0xFF020617),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFFF97316), Color(0xFFEA580C)],
                ),
              ),
              child: const Icon(Icons.scale, color: Colors.white),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Selamat Datang', style: TextStyle(color: Colors.white)),
                Text('Masuk ke HAI - Hukum AI',
                    style: TextStyle(fontSize: 12, color: Colors.white70)),
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Logo & Title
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
              'Masuk ke HAI - Hukum AI',
              style: TextStyle(fontSize: 22, color: Colors.white),
            ),
            const SizedBox(height: 8),
            const Text(
              'Masukkan username dan password Anda untuk melanjutkan',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),
            // Username Field
            TextField(
              controller: _usernameController,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Masukkan username',
                hintStyle: TextStyle(color: Colors.white70),
                filled: true,
                fillColor: const Color(0xFF111827),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              ),
            ),
            const SizedBox(height: 16),
          
            TextField(
              controller: _passwordController,
              obscureText: true,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Masukkan password',
                hintStyle: TextStyle(color: Colors.white70),
                filled: true,
                fillColor: const Color(0xFF111827),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              ),
            ),
            const SizedBox(height: 16),
            
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: widget.onNavigateToRecovery,
                child: const Text(
                  'Lupa Password?',
                  style: TextStyle(color: Colors.orange, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Login Button
            ElevatedButton(
              onPressed: () {
                widget.onLogin(_usernameController.text, _passwordController.text);
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: const Color(0xFFF97316),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Masuk', style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
            const SizedBox(height: 16),
            
            OutlinedButton(
              onPressed: widget.onContinueWithoutLogin,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: Color(0xFFF97316)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Lanjut Tanpa Login',
                style: TextStyle(fontSize: 16, color: Color(0xFFF97316)),
              ),
            ),
            const SizedBox(height: 16),
            // Register Link
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Belum punya akun? ',
                  style: TextStyle(color: Colors.white70),
                ),
                TextButton(
                  onPressed: widget.onNavigateToRegister,
                  child: const Text(
                    'Daftar Sekarang',
                    style: TextStyle(color: Colors.orange),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}