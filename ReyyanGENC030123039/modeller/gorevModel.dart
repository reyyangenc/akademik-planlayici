enum GorevTuru { odev, sinav, proje }

class GorevModel {
  final String id;
  final String dersId;
  final String baslik;
  final String aciklama;
  final DateTime teslimTarihi;
  final GorevTuru tur;
  final bool tamamlandi;

  GorevModel({
    required this.id,
    required this.dersId,
    required this.baslik,
    required this.aciklama,
    required this.teslimTarihi,
    required this.tur,
    this.tamamlandi = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'dersId': dersId,
      'baslik': baslik,
      'aciklama': aciklama,
      'teslimTarihi': teslimTarihi.toIso8601String(),
      'tur': tur.name,
      'tamamlandi': tamamlandi,
    };
  }

  factory GorevModel.fromMap(String id, Map<String, dynamic> map) {
    return GorevModel(
      id: id,
      dersId: map['dersId'] ?? '',
      baslik: map['baslik'] ?? '',
      aciklama: map['aciklama'] ?? '',
      teslimTarihi: DateTime.parse(map['teslimTarihi']),
      tur: GorevTuru.values.firstWhere(
        (e) => e.name == map['tur'],
        orElse: () => GorevTuru.odev,
      ),
      tamamlandi: map['tamamlandi'] ?? false,
    );
  }
}
