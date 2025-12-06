import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Hanya perlu satu variabel untuk menampilkan username
  String _displayName = 'Pengguna'; 

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // Fungsi untuk memuat Username
  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    
    // HANYA AMBIL USERNAME SESI
    final username = prefs.getString('sessionUsername');
    
    // Username adalah satu-satunya data yang akan ditampilkan
    final userToDisplay = username ?? 'Pengguna'; 
    
    setState(() {
      _displayName = userToDisplay;
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    
    await prefs.setBool('isLoggedIn', false);
    
    if (!mounted) return;
    
    Navigator.of(context).pushReplacementNamed('/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.indigo.shade100,
                child: Icon(Icons.verified_user, size: 70, color: Colors.indigo),
              ),
              const SizedBox(height: 30),
              
              Text(
                'Selamat Datang Kembali',
                style: TextStyle(fontSize: 20, color: Colors.grey.shade700),
              ),
              // Menampilkan Username Sesi
              Text(
                _displayName,
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.indigo),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'Data sesi Anda aktif dan berhasil ditampilkan.',
                style: TextStyle(fontSize: 14, color: Colors.green),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _logout,
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout', style: TextStyle(fontSize: 18)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}