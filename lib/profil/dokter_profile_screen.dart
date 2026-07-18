import 'package:flutter/material.dart';
import '../services/booking_dokter_screen.dart';

class DokterProfileScreen extends StatelessWidget {
  final String nama;
  final String spesialis;
  final String harga;
  final String foto;

  const DokterProfileScreen({
    super.key,
    required this.nama,
    required this.spesialis,
    required this.harga,
    required this.foto,
  });

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
backgroundColor: const Color(0xFFF6F7FB),

  appBar: AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
    title: Text(
      nama,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
    iconTheme:
        const IconThemeData(color: Colors.black),
  ),

  body: SingleChildScrollView(
    padding: const EdgeInsets.all(20),

    child: Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(20),
          ),

          child: Column(
            children: [
              CircleAvatar(
                radius: 60,
                backgroundImage:
                    AssetImage(foto),
              ),

              const SizedBox(height: 15),

              Text(
                nama,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                spesialis,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),
                  SizedBox(width: 5),
                  Text(
                    "4.9",
                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 20),
                  Icon(
                    Icons.work_outline,
                    color: Colors.blue,
                  ),
                  SizedBox(width: 5),
                  Text("10+ Tahun"),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                "Tentang Dokter",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Dokter berpengalaman dalam menangani berbagai kasus kesehatan sesuai bidang spesialisasinya. Memberikan pelayanan terbaik dan profesional kepada pasien.",
                style: TextStyle(
                  color: Colors.black54,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Text(
                "Biaya Konsultasi",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                harga,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                  color: Color(0xFF4A6CF7),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  ),

  bottomNavigationBar: Padding(
    padding: const EdgeInsets.all(20),
    child: SizedBox(
      height: 55,
      
child: ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFF4A6CF7),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
  ),

  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookingDokterScreen(
          namaDokter: nama,
          spesialis: spesialis,
          harga: harga,
          foto: foto,
        ),
      ),
    );
  },

  child: const Text(
    "Booking Sekarang",
    style: TextStyle(
      color: Colors.white,
      fontSize: 16,
    ),
  ),
  ),
  ),
  ),
);       
}
}
