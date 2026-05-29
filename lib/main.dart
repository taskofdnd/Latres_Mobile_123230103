import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'data/shared_pref_helper.dart';
import 'pages/login_page.dart';
import 'pages/main_navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inisialisasi Hive untuk Favorite Page
  await Hive.initFlutter();
  await Hive.openBox('favorite_shows');

  // Cek apakah user sudah login sebelumnya
  bool isLoggedIn = await SharedPrefHelper.isLoggedIn();

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NontonSkuy!',
      theme: ThemeData.dark().copyWith( // Tema gelap sesuai contoh gambar
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.red,
        colorScheme: const ColorScheme.dark(primary: Colors.red),
      ),
      home: isLoggedIn ? const MainNavigation() : const LoginPage(),
    );
  }
}