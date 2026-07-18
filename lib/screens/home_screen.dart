import 'package:flutter/material.dart';
import 'booking_screen.dart';
import 'spesialis_screen.dart';
import 'riwayat_booking_screen.dart';
import 'detail_booking_screen.dart';
import '../services/booking_service.dart';
import '../models/booking_model.dart';
import '../widgets/bottom_navbar.dart';


class HomeScreen extends StatefulWidget {

  final String nama;

  const HomeScreen({
    super.key,
    required this.nama,
  });

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

      final bookingService = BookingService();

      BookingModel? lastBooking;

      @override
      void initState() {
        super.initState();
        loadLastBooking();
      }

      Future<void> loadLastBooking() async {
        lastBooking = await bookingService.getLastBooking();
        setState(() {});
      }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),

          children: [

            /// LOGO
            Align(
              alignment: Alignment.centerRight,
              child: Image.asset(
                "assets/images/logo.png",
                height: 45,
                errorBuilder: (_, __, ___) =>
                    const Icon(
                  Icons.local_hospital,
                  color: Colors.blue,
                  size: 45,
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// WELCOME
            Text(
              "Halo, ${widget.nama} 👋",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),

            const Text(
              "Mau konsultasi hari ini?",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 20),

            /// SEARCH BAR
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

              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  prefixIcon:
                      Icon(Icons.search),
                  hintText:
                      "Cari dokter/spesialis",
                ),
              ),
            ),

            const SizedBox(height: 25),

            /// BANNER
            Container(
              height: 170,
              padding:
                  const EdgeInsets.all(20),

            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color.fromARGB(255, 233, 237, 255),
                  Color.fromARGB(255, 234, 239, 255),
                ],
              ),
  borderRadius:
      BorderRadius.circular(25),
),
              child: Row(
                children: [

                  Expanded(
                    flex: 3,

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                      children: [

                        Text(
                          "Layanan Kesehatan",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "Dalam Genggaman",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          "Booking mudah, konsultasi aman kapan saja & di mana saja",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors
                                .black54,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    flex: 2,

                    child: Image.asset(
                      "assets/images/dokter.png",
                      fit: BoxFit.contain,

                      errorBuilder:
                          (_, __, ___) =>
                              const Icon(
                        Icons
                            .medical_services,
                        color: Colors.blue,
                        size: 90,
                      ),
                    ),
                  ),
                  
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// MENU
Row(
  mainAxisAlignment:
      MainAxisAlignment.spaceBetween,
  children: [

    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BookingScreen(
              nama: widget.nama,
            ),
          ),
        );
      },
      child: menuCard(
        Icons.assignment_outlined,
        "Booking",
      ),
    ),

    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SpesialisScreen(
               namaUser: widget.nama,
            ),
          ),
        );
      },
      child: menuCard(
        Icons.medical_services,
        "Dokter",
      ),
    ),

    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RiwayatBookingScreen(
            namaUser: widget.nama,
            ),
          ),
        );
      },
      child: menuCard(
        Icons.history,
        "Riwayat",
      ),
    ),
  ],
),
            const SizedBox(height: 30),

            /// HEADER RIWAYAT
            Row(
              mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,

              children: [

                Text(
                  "Riwayat Terakhir",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RiwayatBookingScreen(
        namaUser: widget.nama,        ),
      ),
    );
  },
  child: const Text(
    "Lihat Semua",
    style: TextStyle(
      color: Color(0xFF4A6CF7),
      fontWeight: FontWeight.bold,
    ),
  ),
),              ],
            ),
    const SizedBox(height: 30),
      lastBooking == null ? Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const Center(
                child: Text(
                  "Belum ada riwayat booking",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ),
            )
          : Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage(
                      "assets/images/drgaluh.jpg",
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Text(
                          lastBooking!.namaDokter,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          lastBooking!.spesialis,
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "${lastBooking!.tanggal} | ${lastBooking!.jam}",
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: lastBooking!.status ==
                              "Diproses"
                          ? Colors.orange.shade100
                          : lastBooking!.status ==
                                  "Selesai"
                              ? Colors.green.shade100
                              : Colors.red.shade100,
                      borderRadius:
                          BorderRadius.circular(8),
                    ),
                    child: Text(
                      lastBooking!.status,
                      style: TextStyle(
                        color: lastBooking!.status ==
                                "Diproses"
                            ? Colors.orange
                            : lastBooking!.status ==
                                    "Selesai"
                                ? Colors.green
                                : Colors.red,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

      const SizedBox(height: 150),
          ],
        ),
      ),

      /// BOTTOM NAVIGATION
    bottomNavigationBar: BottomNavbar(
  currentIndex: 0,
  namaUser: widget.nama,
), );

  }

  Widget menuCard(
    IconData icon,
    String title,
  ) {
    return Container(
      width: 95,
      height: 100,

      decoration: BoxDecoration(
        color: const Color(0xFFEFF1FF),

        borderRadius:
            BorderRadius.circular(15),
      ),

      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Icon(
            icon,
            size: 35,
          ),

          const SizedBox(height: 8),

          Text(
            title,
            textAlign: TextAlign.center,

            style: const TextStyle(
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class NavItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const NavItem({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment:
          MainAxisAlignment.center,

      children: [

        Icon(
          icon,
          size: 28,
        ),

        const SizedBox(height: 4),

        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            fontWeight:
                FontWeight.w600,
          ),
        ),
      ],
    );
  }
}