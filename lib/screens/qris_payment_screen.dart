import 'package:flutter/material.dart';
import 'detail_booking_screen.dart';
import '../services/booking_service.dart';

class QrisPaymentScreen extends StatelessWidget {
  
  final bookingService = BookingService();

  final String namaDokter;
  final String spesialis;
  final String tanggal;
  final String jam;
  final String harga;
  final String foto;
  final String namaPasien;
  final String umur;
  final String keluhan;

  QrisPaymentScreen({
    super.key,
    required this.namaDokter,
    required this.spesialis,
    required this.tanggal,
    required this.jam,
    required this.harga,
    required this.foto,
    required this.namaPasien,
    required this.umur,
    required this.keluhan,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),

      appBar: AppBar(
        title: const Text("Pembayaran QRIS"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            const Text(
              "Scan QRIS untuk melakukan pembayaran",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(20),
              ),

              child: Image.asset(
                "assets/images/qris.jpeg",
                height: 280,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              harga,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () async {
                  final booking = await bookingService.saveBooking(
                    namaPasien: namaPasien,
                    umur: umur,
                    keluhan: keluhan,
                    namaDokter: namaDokter,
                    spesialis: spesialis,
                    tanggal: tanggal,
                    jam: jam,
                    harga: harga,
                  );

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailBookingScreen(
                        bookingId: booking.id,
                        namaUser: namaPasien,
                        namaDokter: booking.namaDokter,
                        spesialis: booking.spesialis,
                        tanggal: booking.tanggal,
                        jam: booking.jam,
                        harga: booking.harga,
                        foto: foto,
                      ),
                    ),
                  );
                },

                child: const Text(
                  "Saya Sudah Bayar",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}