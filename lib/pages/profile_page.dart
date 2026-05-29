import 'package:flutter/material.dart';
import '../data/shared_pref_helper.dart';
import 'login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profil")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
              const SizedBox(height: 16),
              
              // Load Username dari SharedPreferences
              FutureBuilder<String>(
                future: SharedPrefHelper.getUsername(),
                builder: (context, snapshot) {
                  return Text(
                    snapshot.data ?? "Loading...",
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  );
                },
              ),
              const SizedBox(height: 24),
              const Divider(color: Colors.grey),
              const SizedBox(height: 16),
              
              // Kesan dan Pesan Praktikum
              const Text(
                "Kesan Praktikum:",
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
              ),
              const Text(
                "Praktikum Mobile seru banget dan asyik! Banyak dapet insight baru tentang ekosistem Flutter.",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              const Text(
                "Pesan:",
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
              ),
              const Text(
                "Terima kasih banyak untuk para asisten praktikum atas bimbingan dan kesabarannya selama satu semester ini! Hehe.",
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () async {
                    await SharedPrefHelper.logout(); // Hapus session
                    if (context.mounted) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginPage()),
                        (route) => false, // Bersihkan backstack navigasi
                      );
                    }
                  },
                  child: const Text("Logout", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}