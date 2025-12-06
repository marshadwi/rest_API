import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    
    final prefs = await SharedPreferences.getInstance();
    final inputIdentifier = _userController.text.trim(); // Bisa Username atau Email
    final inputPassword = _passController.text.trim();

    // Ambil data yang tersimpan untuk verifikasi
    final storedUsername = prefs.getString('registeredUsername'); 
    final storedPassword = prefs.getString('registeredPassword'); 

    // Cek kecocokan Username/Password
    if (inputIdentifier == storedUsername && inputPassword == storedPassword) {
      
      // Jika Berhasil, BUAT SESI di Shared Preference
      await prefs.setBool('isLoggedIn', true); 
      await prefs.setString('sessionUsername', storedUsername!); // Simpan Username Sesi

      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed('/home');
      
    } else {
      _showError('Username/Email atau Password salah.');
    }
  }

  void _showError(String message) {
     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Akun')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Card(
              elevation: 10,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Masuk ke Akun Anda', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo)),
                    const SizedBox(height: 35),
                    
                    // Input Username/Email (Field Identifikasi)
                    _buildTextField(
                      controller: _userController, 
                      label: 'Username atau Email', 
                      icon: Icons.person
                    ),
                    const SizedBox(height: 20),

                    // Input Password
                    _buildTextField(
                      controller: _passController, 
                      label: 'Password', 
                      icon: Icons.lock_outline,
                      obscureText: true,
                    ),
                    
                    // Tombol Lupa Password (Rekomendasi Tambahan)
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          _showError('Fitur Lupa Password belum diimplementasikan.');
                        },
                        child: const Text('Lupa Password?', style: TextStyle(color: Colors.indigo)),
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                    
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          elevation: 5,
                        ),
                        child: const Text('Masuk', style: TextStyle(fontSize: 18)),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed('/register');
                      },
                      child: const Text(
                        'Belum punya akun? Daftar di sini', 
                        style: TextStyle(color: Colors.indigo)
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  // Widget Reusable untuk Input yang Keren
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: (value) => value!.isEmpty ? '$label tidak boleh kosong' : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.indigo),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.indigo, width: 2),
        ),
      ),
    );
  }
}