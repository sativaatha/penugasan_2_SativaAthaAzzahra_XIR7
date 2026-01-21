import 'package:flutter/material.dart';
import 'package:flutter_application_5/models/user_login.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});
  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  UserLogin userLogin = UserLogin();
  String? nama;
  String? role;

  getUserLogin() async {
    var user = await userLogin.getUserLogin();
    if (user.status != false) {
      setState(() {
        nama = user.nama_user;
        role = user.role;
      });
    }
  }

  // Fungsi Logout: Mengarahkan ke Login dan menghapus semua riwayat page
  void prosesLogout() {
    // Navigator.pushNamedAndRemoveUntil memastikan user tidak bisa kembali ke Dashboard setelah logout
    Navigator.pushNamedAndRemoveUntil(
      context, 
      '/login', // Pastikan nama route '/login' ini sudah terdaftar di main.dart
      (route) => false, 
    );
  }

  @override
  void initState() {
    super.initState();
    getUserLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50, // Latar belakang pink lembut sesuai gambar
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: prosesLogout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon profil sesuai tampilan di gambar
            const Icon(Icons.account_circle, size: 120, color: Colors.pink),
            const SizedBox(height: 20),
            
            // Teks Sambutan
            Text(
              "Selamat Datang, ${nama ?? 'User'}", 
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              "Role Anda: ${role ?? '-'}",
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 40),
            
            // TOMBOL LOGOUT UTAMA
            SizedBox(
              width: 220,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: prosesLogout, // Memanggil fungsi logout
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink, // Warna pink solid sesuai gambar
                  foregroundColor: Colors.white,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                icon: const Icon(Icons.power_settings_new),
                label: const Text(
                  "LOGOUT",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}