class DersModel {
  final String id;
  final String ad;
  final String ogretmen;
  final int kredi;
  final String gun;
  final String saat;

  DersModel({
    required this.id,
    required this.ad,
    required this.ogretmen,
    required this.kredi,
    required this.gun,
    required this.saat,
  });

  Map<String, dynamic> toMap() {
    return {
      'ad': ad,
      'ogretmen': ogretmen,
      'kredi': kredi,
      'gun': gun,
      'saat': saat,
    };
  }

  factory DersModel.fromMap(String id, Map<String, dynamic> map) {
    return DersModel(
      id: id,
      ad: map['ad'] ?? '',
      ogretmen: map['ogretmen'] ?? '',
      kredi: map['kredi'] ?? 0,
      gun: map['gun'] ?? '',
      saat: map['saat'] ?? '',
    );
  }
}
