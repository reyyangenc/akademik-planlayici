import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SqliteService {
  static Database? veritabani;

  Future<Database> veritabaniAc() async {
    if (veritabani != null) {
      return veritabani!;
    }

    String veritabaniYolu = await getDatabasesPath();
    String dosyaYolu = join(veritabaniYolu, 'akademikPlanlayici.db');

    veritabani = await openDatabase(
      dosyaYolu,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE kullanici(id INTEGER PRIMARY KEY, adSoyad TEXT, email TEXT, fotoUrl TEXT)',
        );
      },
    );

    return veritabani!;
  }

  Future<void> kullaniciEkle() async {
    final db = await veritabaniAc();

    final liste = await db.query('kullanici');

    if (liste.isEmpty) {
      await db.insert('kullanici', {
        'id': 1,
        'adSoyad': 'Reyyan Genç',
        'email': 'reyyangenc@gmail.com',
        'fotoUrl':
            'https://wtwujelacjfyvkwmihns.supabase.co/storage/v1/object/public/akademikplanlama/twitty.jpg',
      });
    } else {
      await db.update(
        'kullanici',
        {
          'adSoyad': 'Reyyan Genç',
          'email': 'reyyangenc@gmail.com',
          'fotoUrl':
              'https://wtwujelacjfyvkwmihns.supabase.co/storage/v1/object/public/akademikplanlama/twitty.jpg',
        },
        where: 'id = ?',
        whereArgs: [1],
      );
    }
  }

  Future<Map<String, dynamic>?> kullaniciGetir() async {
    final db = await veritabaniAc();

    final liste = await db.query('kullanici', where: 'id = ?', whereArgs: [1]);

    if (liste.isNotEmpty) {
      return liste.first;
    }

    return null;
  }
}
