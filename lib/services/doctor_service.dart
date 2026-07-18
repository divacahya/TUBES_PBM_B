import 'package:supabase_flutter/supabase_flutter.dart';

class DoctorService {
  final supabase = Supabase.instance.client;

  Stream<List<Map<String, dynamic>>> getDoctors() {
    return supabase
        .from('doctors')
        .stream(primaryKey: ['id'])
        .order('nama');
  }

  // TAMBAHKAN INI
  Stream<List<Map<String, dynamic>>> getFeaturedDoctors() {
    return supabase
        .from('doctors')
        .stream(primaryKey: ['id'])
        .limit(4);
  }
}