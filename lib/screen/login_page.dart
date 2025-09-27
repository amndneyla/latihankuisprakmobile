import 'package:flutter/material.dart';
import 'package:latihankuismobile/screen/home_page.dart';

const Color purplePrimary = Color(0xFF6A1B9A);
const Color creamBackground = Color(0xFFFAF0E6);
const Color darkText = Color(0xFF333333);
const Color lavenderAccent = Color(0xFFE1BEE7);

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final usernameC = TextEditingController();
  final passwordC = TextEditingController();

  @override
  void dispose() {
    usernameC.dispose();
    passwordC.dispose();
    super.dispose();
  }

  void _login() {
    final username = usernameC.text.trim();
    final password = passwordC.text.trim();

    final bool success = (username == "amanda" && password == "amanda123");

    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return HomePage(username: username);
          },
        ),
      );
      _showSnackbar("Login Berhasil! Selamat datang.", true);
    } else {
      _showSnackbar("Login Gagal. Cek username dan password.", false);
    }
  }

  void _showSnackbar(String text, bool isSuccess) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: isSuccess
            ? Colors.green.shade600
            : Colors.red.shade600,
        content: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String labelText,
    required String hintText,
    required IconData icon,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        style: const TextStyle(color: darkText),
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          prefixIcon: Icon(icon, color: purplePrimary),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: lavenderAccent, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: purplePrimary, width: 3),
          ),
          labelStyle: TextStyle(color: darkText.withOpacity(0.6)),
        ),
      ),
    );
  }

  Widget _loginButton() {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _login,
        style: ElevatedButton.styleFrom(
          backgroundColor: purplePrimary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 8,
          shadowColor: purplePrimary.withOpacity(0.6),
        ),
        child: const Text(
          "LOGIN",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: creamBackground,
        appBar: AppBar(
          title: const Text(
            "Game Store Login",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: purplePrimary,
          elevation: 6,
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.sports_esports,
                    size: 150,
                    color: purplePrimary,
                  ),
                  const SizedBox(height: 40),

                  _inputField(
                    controller: usernameC,
                    labelText: "Username",
                    hintText: "amanda",
                    icon: Icons.person_outline,
                  ),

                  _inputField(
                    controller: passwordC,
                    labelText: "Password",
                    hintText: "amanda123",
                    icon: Icons.lock_outline,
                    isPassword: true,
                  ),

                  const SizedBox(height: 30),

                  _loginButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
