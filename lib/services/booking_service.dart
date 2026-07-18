import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/booking_model.dart';

class BookingService {
  final supabase = Supabase.instance.client;

  Future<BookingModel> saveBooking({
    required String namaPasien,
    required String umur,
    required String keluhan,
    required String namaDokter,
    required String spesialis,
    required String tanggal,
    required String jam,
    required String harga,
  }) async {
    final response = await supabase
        .from('bookings')
        .insert({
          "nama_pasien": namaPasien,
          "umur": umur,
          "keluhan": keluhan,
          "nama_dokter": namaDokter,
          "spesialis": spesialis,
          "tanggal": tanggal,
          "jam": jam,
          "harga": harga,
          "status": "Diproses",
        })
        .select()
        .single();

      return BookingModel.fromJson(response);
    }

  Future<List<BookingModel>> getBookings() async {
    final response = await supabase
        .from('bookings')
        .select()
        .order('created_at', ascending: false);

    return response
        .map<BookingModel>(
          (e) => BookingModel.fromJson(e),
        )
        .toList();
  }

  Future<BookingModel?> getLastBooking() async {

    final response = await supabase
        .from('bookings')
        .select()
        .eq('status', 'Diproses')
        .order('id', ascending: false)
        .limit(1);

    if (response.isEmpty) {
      return null;
    }

    return BookingModel.fromJson(response.first);
  }

  Future<void> updateStatus({
    required int id,
    required String status,
  }) async {
    await supabase
        .from('bookings')
        .update({
          "status": status,
        })
        .eq("id", id);
  }

  Future<void> deleteBooking(int id) async {
    await supabase
        .from('bookings')
        .delete()
        .eq("id", id);
  }
}