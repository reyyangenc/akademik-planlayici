import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient _supabase = Supabase.instance.client;

  String resimUrlGetir(String bucketAdi, String dosyaAdi) {
    return _supabase.storage.from(bucketAdi).getPublicUrl(dosyaAdi);
  }
}
