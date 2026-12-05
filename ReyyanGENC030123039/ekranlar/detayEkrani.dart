import 'package:flutter/material.dart';
import '../modeller/dersModel.dart';
import '../widgetlar/global/customAppDrawer.dart';

class DetayEkrani extends StatelessWidget {
  const DetayEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final ders = ModalRoute.of(context)!.settings.arguments as DersModel;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ders Detayı',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.4),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      drawer: const CustomAppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 28,
                          child: Icon(Icons.school),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            ders.ad,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),
                    const Divider(),

                    bilgiSatiri(Icons.person, 'Öğretmen', ders.ogretmen),
                    bilgiSatiri(Icons.star, 'Kredi', ders.kredi.toString()),
                    bilgiSatiri(Icons.calendar_today, 'Gün', ders.gun),
                    bilgiSatiri(Icons.access_time, 'Saat', ders.saat),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget bilgiSatiri(IconData icon, String baslik, String deger) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 12),
          Text(
            '$baslik: ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(child: Text(deger)),
        ],
      ),
    );
  }
}
