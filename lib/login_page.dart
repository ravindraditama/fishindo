import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordHidden = true;
  bool isConnected = true; // dummy koneksi

  void loginDummy() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email & Password wajib diisi')),
      );
      return;
    }

    // dummy login sukses → pindah ke HomePage (Page 2)
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: LayoutBuilder(
  builder: (context, constraints) {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: constraints.maxHeight, // Column minimal setinggi layar
        ),
        child: IntrinsicHeight(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // center vertikal
              crossAxisAlignment: CrossAxisAlignment.stretch, // lebar penuh
              children: [
                buildEmailField(),
                const SizedBox(height: 16),
                buildPasswordField(),
                const SizedBox(height: 20),
                buildLoginButton(),
                const SizedBox(height: 20),
                buildConnectionStatus(),
              ],
            ),
          ),
        ),
      ),
    );
  },
),

    );
  }

  Widget buildEmailField() {
    return TextField(
      controller: emailController,
      keyboardType: TextInputType.emailAddress,
      decoration: const InputDecoration(
        labelText: 'Email',
        hintText: 'Masukkan email kamu',
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget buildPasswordField() {
    return TextField(
      controller: passwordController,
      obscureText: isPasswordHidden,
      decoration: InputDecoration(
        labelText: 'Password',
        hintText: 'Masukkan password',
        border: const OutlineInputBorder(),
        suffixIcon: IconButton(
          icon: Icon(isPasswordHidden ? Icons.visibility_off : Icons.visibility),
          onPressed: () {
            setState(() {
              isPasswordHidden = !isPasswordHidden;
            });
          },
        ),
      ),
    );
  }

  Widget buildLoginButton() {
    return ElevatedButton(
      onPressed: loginDummy,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: const Text(
        'LOGIN',
        style: TextStyle(fontSize: 16),
      ),
    );
  }

  Widget buildConnectionStatus() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(isConnected ? Icons.wifi : Icons.wifi_off,
            color: isConnected ? Colors.green : Colors.red),
        const SizedBox(width: 8),
        Text(
          isConnected ? 'Internet Terhubung' : 'Tidak Ada Koneksi',
          style: TextStyle(
            color: isConnected ? Colors.green : Colors.red,
          ),
        ),
      ],
    );
  }
}
