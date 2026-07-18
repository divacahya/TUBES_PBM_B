import 'package:flutter/material.dart';

import '../screens/home_screen.dart';
import '../screens/riwayat_booking_screen.dart';
import '../screens/detail_booking_screen.dart';
import '../screens/profil_screen.dart';

import '../services/booking_service.dart';

class BottomNavbar extends StatelessWidget {
  final int currentIndex;
  final String namaUser;

  const BottomNavbar({
    super.key,
    required this.currentIndex,
    required this.namaUser,
  });

  @override
  Widget build(BuildContext context) {
    final bookingService = BookingService();

    return Container(
      height: 85,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFE0E0E0),
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [

          /// HOME
          navItem(
            context,
            index: 0,
            icon: Icons.home,
            title: "Home",
            page: HomeScreen(
              nama: namaUser,
            ),
          ),

          /// RIWAYAT
          navItem(
            context,
            index: 1,
            icon: Icons.receipt_long,
            title: "Riwayat",
            page: RiwayatBookingScreen(
              namaUser: namaUser,
            ),
          ),

          /// BOOKING
          InkWell(
            onTap: () async {

              final booking =
                  await bookingService.getLastBooking();

              if (booking == null) {

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content:
                        Text("Belum ada booking."),
                  ),
                );

                return;
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      DetailBookingScreen(
                    bookingId: booking.id,
                    namaUser: namaUser,
                    namaDokter:
                        booking.namaDokter,
                    spesialis:
                        booking.spesialis,
                    tanggal:
                        booking.tanggal,
                    jam: booking.jam,
                    harga:
                        booking.harga,
                    foto:
                        "assets/images/drgaluh.jpg",
                  ),
                ),
              );
            },
            child: NavItem(
              icon: Icons.calendar_today,
              title: "Booking",
              selected: currentIndex == 2,
            ),
          ),

          /// PROFIL
          navItem(
            context,
            index: 3,
            icon: Icons.person,
            title: "Profil",
            page: ProfilScreen(
              namaUser: namaUser,
            ),
          ),
        ],
      ),
    );
  }

  Widget navItem(
    BuildContext context, {
    required int index,
    required IconData icon,
    required String title,
    required Widget page,
  }) {
    return InkWell(
      onTap: () {

        if (currentIndex == index) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => page,
          ),
        );
      },
      child: NavItem(
        icon: icon,
        title: title,
        selected: currentIndex == index,
      ),
    );
  }
}

class NavItem extends StatelessWidget {

  final IconData icon;
  final String title;
  final bool selected;

  const NavItem({
    super.key,
    required this.icon,
    required this.title,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      mainAxisAlignment:
          MainAxisAlignment.center,
      children: [

        Icon(
          icon,
          color: selected
              ? const Color(0xFF4A6CF7)
              : const Color.fromARGB(137, 0, 0, 0),
        ),

        const SizedBox(height: 5),

        Text(
          title,
          style: TextStyle(
            color: selected
                ? const Color(0xFF4A6CF7)
                : const Color.fromARGB(137, 0, 0, 0),
            fontWeight: selected
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}