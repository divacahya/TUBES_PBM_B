import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/bottom_navbar.dart';
import '../dokter/dokter_penyakit_dalam_screen.dart';
import '../dokter/dokter_poli_screen.dart';
import '../dokter/dokter_gigi_screen.dart';
import '../services/doctor_service.dart';

class BookingScreen extends StatefulWidget {

  final String nama;
  

  const BookingScreen({
    super.key,
    required this.nama,
  });

  @override
  State<BookingScreen> createState() =>
      _BookingScreenState();
}
class _BookingScreenState
    extends State<BookingScreen> {

  String searchText = "";
  
  final doctorService = DoctorService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),

          children: [

            /// HEADER
            Row(
              children: [

                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.arrow_back_ios,
                  ),
                ),

                const Expanded(
                  child: Center(
                    child: Text(
                      "Konsultasi Booking",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                Image.asset(
                  "assets/images/logo.png",
                  height: 40,
                  errorBuilder: (_, __, ___) =>
                      const Icon(
                    Icons.local_hospital,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// SEARCH
            Container(
              height: 45,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(15),
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),
child: TextField(
  onChanged: (value) {
    setState(() {
      searchText = value;
    });
  },
  decoration: const InputDecoration(
    border: InputBorder.none,
    prefixIcon: Icon(Icons.search),
    hintText: "Cari dokter/spesialis",
  ),
),            ),

            const SizedBox(height: 20),

            /// BANNER
            Container(
              height: 150,
              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: const Color(0xFFF1F3FF),
                borderRadius:
                    BorderRadius.circular(15),
              ),

              child: Row(
                children: [

                  const Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [

                        Text(
                          "Konsultasi dengan dokter terbaik",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          "Pilih dokter sesuai kebutuhan anda",
                        ),
                      ],
                    ),
                  ),

                  SizedBox(
                    width: 130,
                    height: 130,
                    child: Image.asset(
                      "assets/images/booking-konsul.png",
                      fit: BoxFit.contain,
                      errorBuilder:
                          (_, __, ___) =>
                              const Icon(
                        Icons.medical_services,
                        size: 80,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ],
              ),
            ),

const SizedBox(height: 25),

const Text(
  "Pilih Spesialis",
  style: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 18),

Row(
  children: [

    Expanded(
      child: spesialisCard(
        icon: Icons.coronavirus,
        title: "Penyakit Dalam",
        onTap: (){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const DokterPenyakitDalamScreen(),
            ),
          );
        },
      ),
    ),

    const SizedBox(width:15),

    Expanded(
      child: spesialisCard(
        icon: Icons.child_care,
        title: "Gigi",
        onTap: (){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const DokterGigiScreen(),
            ),
          );
        },
      ),
    ),

    const SizedBox(width:15),

    Expanded(
      child: spesialisCard(
        icon: Icons.medical_services,
        title: "Poli",
        onTap: (){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const DokterPoliScreen(),
            ),
          );
        },
      ),
    ),

  ],
),

const SizedBox(height:30),
const Text(
  "Dokter Tersedia",
  style: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
),
            const SizedBox(height: 15),
StreamBuilder(
  stream: doctorService.getFeaturedDoctors(),
  builder: (context,snapshot){

    if(!snapshot.hasData){

      return const Center(
        child:CircularProgressIndicator(),
      );

    }

final doctors = List<Map<String, dynamic>>.from(snapshot.data!);

final now = DateTime.now();

final seed =
    now.year * 10000 +
    now.month * 100 +
    now.day;

doctors.shuffle(Random(seed));

final featuredDoctors = doctors.take(4).toList();

    return Column(

      children: featuredDoctors.map((doctor) {

        return doctorCard(

          doctor['nama'],

          doctor['spesialis'],

          "Rp${doctor['harga']}",

          doctor['rating'].toString(),

          doctor['pengalaman'],

          doctor['foto'] ?? "",

        );

      }).toList(),

    );

  },
),
            const SizedBox(height: 100),
          ],
        ),
      ),

      /// BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavbar(
      currentIndex: 2,
      namaUser: widget.nama,
      ),
    );
  }

Widget spesialisCard({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(20),

    child: Column(
      children: [

        Container(
          width: 65,
          height: 65,

          decoration: BoxDecoration(
            color: const Color(0xffEEF2FF),
            shape: BoxShape.circle,
          ),

          child: Icon(
            icon,
            size: 30,
            color: const Color(0xFF4A6CF7),
          ),
        ),

        const SizedBox(height: 10),

        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}  
Widget doctorCard(
  String nama,
  String spesialis,
  String harga,
  String rating,
  String pengalaman,
  String foto,
) {
  return Container(
    margin: const EdgeInsets.only(bottom: 18),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 15,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// FOTO DOKTER
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.asset(
            foto,
            width: 80,
            height: 80,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) {
              return Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xffEEF2FF),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(
                  Icons.person,
                  size: 40,
                  color: Color(0xFF4A6CF7),
                ),
              );
            },
          ),
        ),

        const SizedBox(width: 15),

        /// INFORMASI DOKTER
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                nama,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                spesialis,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [

                  const Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 17,
                  ),

                  const SizedBox(width: 4),

                  Text(
                    rating,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(width: 15),

                  const Icon(
                    Icons.work_outline,
                    color: Color(0xFF4A6CF7),
                    size: 17,
                  ),

                  const SizedBox(width: 4),

                  Text(
                    pengalaman,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "Mulai dari",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        harga,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4A6CF7),
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  SizedBox(
                    height: 40,
                    child: ElevatedButton(
                    
                    onPressed: () {

                    if (spesialis == "Penyakit Dalam") {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DokterPenyakitDalamScreen(),
                        ),
                      );

                    } else if (spesialis == "Gigi") {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DokterGigiScreen(),
                        ),
                      );

                    } else {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DokterPoliScreen(),
                        ),
                      );

                    }

                  },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4A6CF7),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(12),
                        ),
                      ),

                      child: const Text(
                        "Booking",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                ],
              ),

            ],
          ),
        ),
      ],
    ),
  );
}
Widget navItem(
    IconData icon,
    String title,
    bool active,
  ) {
    return Column(
      mainAxisAlignment:
          MainAxisAlignment.center,

      children: [

        Icon(
          icon,
          size: 28,
          color: active
              ? const Color(0xFF4A6CF7)
              : Colors.black,
        ),

        const SizedBox(height: 4),

        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: active
                ? const Color(0xFF4A6CF7)
                : Colors.black,
          ),
        ),
      ],
    );
  }
}