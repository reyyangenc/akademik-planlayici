import 'package:flutter/material.dart';
import '../../main.dart';
import '../../servisler/sqliteService.dart';

class CustomAppDrawer extends StatefulWidget {
  const CustomAppDrawer({super.key});

  @override
  State<CustomAppDrawer> createState() => CustomAppDrawerState();
}

class CustomAppDrawerState extends State<CustomAppDrawer> {
  String adSoyad = '';
  String email = '';
  String fotoUrl = '';
  bool koyuTema = false;

  @override
  void initState() {
    super.initState();
    kullaniciBilgileriniGetir();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    koyuTema = MyApp.of(context).koyuTema;
  }

  Future<void> kullaniciBilgileriniGetir() async {
    final sqliteService = SqliteService();

    await sqliteService.kullaniciEkle();

    final kullanici = await sqliteService.kullaniciGetir();

    if (kullanici != null) {
      setState(() {
        adSoyad = kullanici['adSoyad'];
        email = kullanici['email'];
        fotoUrl = kullanici['fotoUrl'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6A4C93), Color(0xFF9D4EDD)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: Colors.white,
                  backgroundImage: fotoUrl.isNotEmpty
                      ? NetworkImage(fotoUrl)
                      : null,
                  child: fotoUrl.isEmpty
                      ? const Icon(
                          Icons.person,
                          size: 42,
                          color: Color(0xFF6A4C93),
                        )
                      : null,
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Bilgisayar Mühendisliği',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        '3. Sınıf',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        adSoyad,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        email,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Ana Sayfa'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/ana',
                (route) => false,
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.menu_book),
            title: const Text('Dersler'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/dersler');
            },
          ),

          ListTile(
            leading: const Icon(Icons.assignment),
            title: const Text('Görevler'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/gorevler');
            },
          ),

          const Divider(),

          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: const Text('Koyu Tema'),
            value: koyuTema,
            onChanged: (value) async {
              setState(() {
                koyuTema = value;
              });

              await MyApp.of(context).temaDegistir(value);
            },
          ),
        ],
      ),
    );
  }
}
