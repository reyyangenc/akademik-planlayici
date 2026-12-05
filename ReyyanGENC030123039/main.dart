import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'ekranlar/anaEkran.dart';
import 'ekranlar/derslerEkrani.dart';
import 'ekranlar/gorevlerEkrani.dart';
import 'ekranlar/detayEkrani.dart';
import 'servisler/sharedPreferencesService.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static MyAppState of(BuildContext context) {
    return context.findAncestorStateOfType<MyAppState>()!;
  }

  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  bool koyuTema = false;

  @override
  void initState() {
    super.initState();
    temaBilgisiniGetir();
  }

  Future<void> temaBilgisiniGetir() async {
    final service = SharedPreferencesService();
    final tema = await service.temaOku();

    setState(() {
      koyuTema = tema;
    });
  }

  Future<void> temaDegistir(bool value) async {
    final service = SharedPreferencesService();

    await service.temaKaydet(value);

    setState(() {
      koyuTema = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Akademik Planlayıcı',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF7F1FA),
        primaryColor: const Color(0xFF6A4C93),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6A4C93),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F1FA),
          foregroundColor: Colors.black87,
          elevation: 0,
          centerTitle: true,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 5,
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8),
        ),
        drawerTheme: const DrawerThemeData(backgroundColor: Color(0xFFF7F1FA)),
        listTileTheme: const ListTileThemeData(iconColor: Color(0xFF6A4C93)),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121018),
        primaryColor: const Color(0xFFB39DDB),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB39DDB),
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF121018),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1F1B2E),
          elevation: 6,
          shadowColor: Colors.black54,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8),
        ),
        drawerTheme: const DrawerThemeData(backgroundColor: Color(0xFF1A1625)),
        listTileTheme: const ListTileThemeData(iconColor: Color(0xFFB39DDB)),
      ),
      themeMode: koyuTema ? ThemeMode.dark : ThemeMode.light,
      home: const AnaEkran(),
      routes: {
        '/ana': (context) => const AnaEkran(),
        '/dersler': (context) => const DerslerEkrani(),
        '/gorevler': (context) => const GorevlerEkrani(),
        '/detay': (context) => const DetayEkrani(),
      },
    );
  }
}
