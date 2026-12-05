import 'package:flutter/material.dart';
import '../modeller/gorevModel.dart';
import '../servisler/firebaseService.dart';
import '../widgetlar/global/customAppBar.dart';
import '../widgetlar/global/customAppDrawer.dart';

class GorevlerEkrani extends StatelessWidget {
  const GorevlerEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final firebaseService = FirebaseService();

    return Scaffold(
      appBar: const CustomAppBar(),
      drawer: const CustomAppDrawer(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Görevlerim',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: StreamBuilder<List<GorevModel>>(
              stream: firebaseService.gorevleriGetir(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Görevler yüklenirken hata oluştu: ${snapshot.error}',
                    ),
                  );
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final gorevler = snapshot.data ?? [];

                if (gorevler.isEmpty) {
                  return const Center(child: Text('Henüz görev eklenmemiş'));
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: gorevler.length,
                  itemBuilder: (context, index) {
                    final gorev = gorevler[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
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
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),

                          leading: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: gorev.tamamlandi
                                  ? Colors.green.withOpacity(0.12)
                                  : const Color(0xFF6A4C93).withOpacity(0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              gorev.tamamlandi
                                  ? Icons.check_circle
                                  : Icons.assignment,
                              color: gorev.tamamlandi
                                  ? Colors.green
                                  : const Color(0xFF6A4C93),
                            ),
                          ),

                          title: Text(
                            gorev.baslik,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              decoration: gorev.tamamlandi
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),

                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(
                              '${gorev.dersId}\n'
                              '${gorev.aciklama}\n'
                              'Teslim: ${gorev.teslimTarihi.day}.${gorev.teslimTarihi.month}.${gorev.teslimTarihi.year}',
                            ),
                          ),

                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6A4C93).withOpacity(0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              gorev.tur.name,
                              style: const TextStyle(
                                color: Color(0xFF6A4C93),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          isThreeLine: true,

                          onTap: () async {
                            await firebaseService.gorevTamamla(
                              gorev.id,
                              !gorev.tamamlandi,
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  gorev.tamamlandi
                                      ? 'Görev tamamlanmadı olarak işaretlendi'
                                      : 'Görev tamamlandı olarak işaretlendi',
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
