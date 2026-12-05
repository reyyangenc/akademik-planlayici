import 'package:cloud_firestore/cloud_firestore.dart';
import '../modeller/dersModel.dart';
import '../modeller/gorevModel.dart';
import '../modeller/hatirlaticiModel.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> dersEkle(DersModel ders) async {
    await _firestore.collection('dersler').add(ders.toMap());
  }

  Stream<List<DersModel>> dersleriGetir() {
    return _firestore.collection('dersler').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return DersModel.fromMap(doc.id, doc.data());
      }).toList();
    });
  }

  Future<void> gorevEkle(GorevModel gorev) async {
    await _firestore.collection('gorevler').add(gorev.toMap());
  }

  Stream<List<GorevModel>> gorevleriGetir() {
    return _firestore.collection('gorevler').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return GorevModel.fromMap(doc.id, doc.data());
      }).toList();
    });
  }

  Future<void> gorevTamamla(String gorevId, bool tamamlandi) async {
    await _firestore.collection('gorevler').doc(gorevId).update({
      'tamamlandi': tamamlandi,
    });
  }

  Future<void> dersSil(String dersId) async {
    await _firestore.collection('dersler').doc(dersId).delete();
  }

  Future<void> gorevSil(String gorevId) async {
    await _firestore.collection('gorevler').doc(gorevId).delete();
  }

  Stream<List<HatirlaticiModel>> hatirlaticilariGetir() {
    return _firestore.collection('hatirlaticilar').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return HatirlaticiModel.fromMap(doc.id, doc.data());
      }).toList();
    });
  }
}
