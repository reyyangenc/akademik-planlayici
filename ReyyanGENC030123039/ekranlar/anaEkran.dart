import 'package:flutter/material.dart';
import '../modeller/dersModel.dart';
import '../modeller/gorevModel.dart';
import '../modeller/hatirlaticiModel.dart';
import '../servisler/firebaseService.dart';
import '../widgetlar/global/customAppBar.dart';
import '../widgetlar/global/customAppDrawer.dart';

class AnaEkran extends StatelessWidget {
  const AnaEkran({super.key});

  @override
  Widget build(BuildContext context) {
    final firebaseService = FirebaseService();

    return Scaffold(
      appBar: const CustomAppBar(),
      drawer: const CustomAppDrawer(),
      body: Builder(
        builder: (scaffoldContext) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6A4C93), Color(0xFF9D4EDD)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 14,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hoş Geldiniz',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Derslerinizi, görevlerinizi ve okul etkinliklerinizi kolayca takip edin.',
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                StreamBuilder<List<DersModel>>(
                  stream: firebaseService.dersleriGetir(),
                  builder: (context, dersSnapshot) {
                    int dersSayisi = dersSnapshot.data?.length ?? 0;

                    return StreamBuilder<List<GorevModel>>(
                      stream: firebaseService.gorevleriGetir(),
                      builder: (context, gorevSnapshot) {
                        int gorevSayisi = gorevSnapshot.data?.length ?? 0;
                        int tamamlananGorevSayisi = 0;

                        if (gorevSnapshot.hasData) {
                          tamamlananGorevSayisi = gorevSnapshot.data!
                              .where((gorev) => gorev.tamamlandi)
                              .length;
                        }

                        return Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: bilgiKarti(
                                    icon: Icons.menu_book,
                                    baslik: 'Dersler',
                                    sayi: dersSayisi.toString(),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: bilgiKarti(
                                    icon: Icons.assignment,
                                    baslik: 'Görevler',
                                    sayi: gorevSayisi.toString(),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            bilgiKarti(
                              icon: Icons.check_circle,
                              baslik: 'Tamamlanan Görevler',
                              sayi: tamamlananGorevSayisi.toString(),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),

                const SizedBox(height: 28),

                const Text(
                  'Yaklaşan Hatırlatmalar',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                StreamBuilder<List<HatirlaticiModel>>(
                  stream: firebaseService.hatirlaticilariGetir(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return const Text(
                        'Hatırlatmalar yüklenirken hata oluştu',
                      );
                    }

                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final hatirlaticilar = snapshot.data ?? [];

                    if (hatirlaticilar.isEmpty) {
                      return const Text('Henüz hatırlatıcı eklenmemiş');
                    }

                    return Column(
                      children: hatirlaticilar.map((hatirlatici) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Card(
                            elevation: 0,
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              leading: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFF6A4C93,
                                  ).withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  hatirlatici.tur == 'etkinlik'
                                      ? Icons.event
                                      : Icons.notifications_active,
                                  color: const Color(0xFF6A4C93),
                                ),
                              ),
                              title: Text(
                                hatirlatici.baslik,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Text(
                                  '${hatirlatici.aciklama}\n'
                                  '${hatirlatici.tarih} - ${hatirlatici.saat}',
                                ),
                              ),
                              trailing: Text(
                                hatirlatici.tur,
                                style: const TextStyle(
                                  color: Color(0xFF6A4C93),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              isThreeLine: true,
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),

                const SizedBox(height: 20),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.calendar_month),
                    title: const Text(
                      'Akademik Takip',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.pushNamed(context, '/dersler');
                    },
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(Icons.dark_mode),
                    title: const Text(
                      'Tema Ayarı',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Scaffold.of(scaffoldContext).openDrawer();
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget bilgiKarti({
    required IconData icon,
    required String baslik,
    required String sayi,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF6A4C93).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, size: 28, color: const Color(0xFF6A4C93)),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sayi,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(baslik),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
