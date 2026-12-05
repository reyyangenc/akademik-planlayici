class HatirlaticiModel {
  final String id;
  final String baslik;
  final String aciklama;
  final String tarih;
  final String saat;
  final String tur;

  HatirlaticiModel({
    required this.id,
    required this.baslik,
    required this.aciklama,
    required this.tarih,
    required this.saat,
    required this.tur,
  });

  Map<String, dynamic> toMap() {
    return {
      'baslik': baslik,
      'aciklama': aciklama,
      'tarih': tarih,
      'saat': saat,
      'tur': tur,
    };
  }

  factory HatirlaticiModel.fromMap(String id, Map<String, dynamic> map) {
    return HatirlaticiModel(
      id: id,
      baslik: map['baslik'] ?? '',
      aciklama: map['aciklama'] ?? '',
      tarih: map['tarih'] ?? '',
      saat: map['saat'] ?? '',
      tur: map['tur'] ?? '',
    );
  }
}
