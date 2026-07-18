import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../services/booking_service.dart';
import '../models/booking_model.dart';


class RiwayatBookingScreen extends StatefulWidget {
  final String namaUser;

  const RiwayatBookingScreen({
    super.key,
    required this.namaUser,
  });

  @override
  State<RiwayatBookingScreen> createState() =>
      _RiwayatBookingScreenState();
}

class _RiwayatBookingScreenState
    extends State<RiwayatBookingScreen> {

  final BookingService bookingService =
      BookingService();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
          ),
          onPressed: () {

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) =>  HomeScreen(
                  nama: widget.namaUser,
                ),
              ),
            );

          },
        ),

        centerTitle: true,

        title: const Text(
          "Riwayat Booking",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: FutureBuilder<List<BookingModel>>(

        future: bookingService.getBookings(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child:
                  CircularProgressIndicator(),
            );

          }

          if (snapshot.hasError) {

            return Center(
              child: Text(
                snapshot.error.toString(),
              ),
            );

          }

          final bookings =
              snapshot.data ?? [];

          return ListView(

            padding:
                const EdgeInsets.all(20),

            children: [

              const Text(
                "Riwayat Konsultasi",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                "Lihat seluruh riwayat booking dokter Anda",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [

                  Expanded(
                    child: statisticCard(
                                            bookings
                          .where(
                            (e) =>
                                e.status ==
                                "Selesai",
                          )
                          .length
                          .toString(),

                      "Selesai",

                      Colors.green,
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: statisticCard(

                      bookings
                          .where(
                            (e) =>
                                e.status ==
                                "Dibatalkan",
                          )
                          .length
                          .toString(),

                      "Dibatalkan",

                      Colors.red,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              if (bookings.isEmpty)

                Container(
                  padding:
                      const EdgeInsets.all(40),

                  alignment: Alignment.center,

                  child: const Column(

                    children: [

                      Icon(
                        Icons.history,
                        size: 70,
                        color: Colors.grey,
                      ),

                      SizedBox(height: 20),

                      Text(
                        "Belum ada riwayat booking",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Silakan melakukan booking terlebih dahulu.",
                        textAlign:
                            TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

              if (bookings.isNotEmpty)

                ...bookings.map((booking) {

                  Color warna;

                  switch (booking.status) {

                    case "Selesai":
                      warna = Colors.green;
                      break;

                    case "Dibatalkan":
                      warna = Colors.red;
                      break;

                    default:
                      warna = Colors.orange;
                  }

                  return riwayatCard(
                    namaDokter:booking.namaDokter,
                    spesialis:booking.spesialis,
                    tanggal:booking.tanggal,
                    jam:booking.jam,
                    harga:booking.harga,
                    status:booking.status,
                    warna:warna,
                  );

                }).toList(),

            ],
          );
        },
      ),
    );
  }
    Widget statisticCard(
    String jumlah,
    String title,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        children: [

          Text(
            jumlah,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget riwayatCard({
    required String namaDokter,
    required String spesialis,
    required String tanggal,
    required String jam,
    required String harga,
    required String status,
    required Color warna,
  }) {

    return Container(

      margin: const EdgeInsets.only(
        bottom: 15,
      ),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(20),

        boxShadow: [

          BoxShadow(
            color:
                Colors.black.withOpacity(
              0.05,
            ),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              CircleAvatar(
                radius: 28,
                backgroundColor:
                    warna.withOpacity(0.15),

                child: Icon(
                  Icons.person,
                  color: warna,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(
                      namaDokter,
                      style: const TextStyle(
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      spesialis,
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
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
                  color:
                      warna.withOpacity(.15),

                  borderRadius:
                      BorderRadius.circular(20),
                ),

                child: Text(
                  status,
                  style: TextStyle(
                    color: warna,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 25),

          Row(
            children: [

              const Icon(
                Icons.calendar_today,
                size: 18,
                color: Colors.grey,
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Text(tanggal),
              ),

              const Icon(
                Icons.access_time,
                size: 18,
                color: Colors.grey,
              ),

              const SizedBox(width: 8),

              Text(jam),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: [

              const Text(
                "Biaya Konsultasi",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const Spacer(),

              Text(
                harga,
                style: const TextStyle(
                  color: Colors.green,
                  fontSize: 16,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}