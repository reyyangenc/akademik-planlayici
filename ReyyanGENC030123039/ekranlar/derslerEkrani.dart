import 'package:flutter/material.dart';
import '../modeller/dersModel.dart';
import '../servisler/firebaseService.dart';
import '../widgetlar/global/customAppBar.dart';
import '../widgetlar/global/customAppDrawer.dart';

class DerslerEkrani extends StatelessWidget {
  const DerslerEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final firebaseService = FirebaseService();

    return Scaffold(
      appBar: const CustomAppBar(),
      drawer: const CustomAppDrawer(),
      body: StreamBuilder<List<DersModel>>(
        stream: firebaseService.dersleriGetir(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Dersler yüklenirken hata oluştu'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final dersler = snapshot.data ?? [];

          if (dersler.isEmpty) {
            return const Center(child: Text('Henüz ders eklenmemiş'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Derslerim',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: dersler.length,
                  itemBuilder: (context, index) {
                    final ders = dersler[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF6A4C93).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.menu_book,
                            color: Color(0xFF6A4C93),
                          ),
                        ),
                        title: Text(ders.ad),
                        subtitle: Text(
                          '${ders.ogretmen}\n${ders.gun} - ${ders.saat}',
                        ),
                        trailing: Text('${ders.kredi} kredi'),
                        isThreeLine: true,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/detay',
                            arguments: ders,
                          );
                        },
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),

                const Text(
                  'Ders Programı',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                dersProgramiTablosu(dersler),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget dersProgramiTablosu(List<DersModel> dersler) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Table(
          border: TableBorder.all(color: Colors.grey, width: 0.5),
          columnWidths: const {
            0: FlexColumnWidth(1.3),
            1: FlexColumnWidth(2.2),
            2: FlexColumnWidth(1.4),
          },
          children: dersProgramiSatirlari(dersler),
        ),
      ),
    );
  }

  List<TableRow> dersProgramiSatirlari(List<DersModel> dersler) {
    List<TableRow> satirlar = [];

    satirlar.add(
      TableRow(
        children: [
          tabloBaslik('Gün'),
          tabloBaslik('Ders'),
          tabloBaslik('Saat'),
        ],
      ),
    );

    for (var ders in dersler) {
      satirlar.add(
        TableRow(
          children: [
            tabloHucre(ders.gun),
            tabloHucre(ders.ad),
            tabloHucre(ders.saat),
          ],
        ),
      );
    }

    return satirlar;
  }

  static Widget tabloBaslik(String yazi) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        yazi,
        style: const TextStyle(fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  static Widget tabloHucre(String yazi) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(yazi, textAlign: TextAlign.center),
    );
  }
}
