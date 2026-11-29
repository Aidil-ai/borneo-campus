import 'package:flutter/material.dart';

import 'data/data_app.dart';
import 'data/penyimpanan.dart';
import 'screens/splash_screen.dart';
import 'theme/tema.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Simpanan.muat();
  runApp(const BorneoCampusApp());
}

class BorneoCampusApp extends StatelessWidget {
  const BorneoCampusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: Profil.namaApp,
      debugShowCheckedModeBanner: false,
      theme: Tema.data,
      home: const SplashScreen(),
    );
  }
}
