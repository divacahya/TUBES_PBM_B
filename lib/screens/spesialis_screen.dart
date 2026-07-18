import 'package:flutter/material.dart';
import '../dokter/dokter_penyakit_dalam_screen.dart';
import '../dokter/dokter_gigi_screen.dart';
import '../dokter/dokter_poli_screen.dart';
import '../widgets/bottom_navbar.dart';

class SpesialisScreen extends StatefulWidget {

  final String namaUser;

  const SpesialisScreen({
    super.key,
    required this.namaUser,
  });

  @override
  State<SpesialisScreen> createState() =>
      _SpesialisScreenState();
}
class _SpesialisScreenState
    extends State<SpesialisScreen> {
void bukaSpesialis(String title) {
  switch (title) {

    case "Penyakit Dalam":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterPenyakitDalamScreen(),
        ),
      );
    case "Gigi":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterGigiScreen(),
        ),
      );
    case "Poli":
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const DokterPoliScreen(),
        ),
      );
      break;

  }
}
  String searchText = "";

  final List<Map<String, dynamic>> spesialisList = [
    {
      "icon": Icons.coronavirus,
      "title": "Penyakit Dalam",
      "subtitle":
          "Dokter spesialis penyakit dalam",
    },
    {
      "icon": Icons.medical_services,
      "title": "Gigi",
      "subtitle":
          "Dokter spesialis gigi",
    },
    {
      "icon": Icons.local_hospital,
      "title": "Poli",
      "subtitle":
          "Dokter spesialis poli umum",
    },
  ];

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
                      "Spesialis Dokter",
                      style: TextStyle(
                        fontSize: 22,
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
                    BorderRadius.circular(12),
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
                  hintText: "Cari spesialis",
                ),
              ),
            ),

const SizedBox(height: 25),

...spesialisList.where((item) {
  return item["title"]
      .toString()
      .toLowerCase()
      .contains(searchText.trim().toLowerCase());
}).map((item) {
return GestureDetector(
  onTap: () {
    bukaSpesialis(
      item["title"] as String,
    );
  },
  child: spesialisItem(
    item["icon"] as IconData,
    item["title"] as String,
    item["subtitle"] as String,
  ),
);
}).toList(),
          ],
        ),
      ),

      /// BOTTOM NAVIGATION
        bottomNavigationBar: BottomNavbar(
          currentIndex: 0,
          namaUser: widget.namaUser,
        ),

);
  }

  Widget spesialisItem(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 15,
      ),

      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ),

      child: Row(
        children: [

          Container(
            width: 60,
            height: 60,

            decoration: const BoxDecoration(
              color: Color(0xFFEFF1FF),
              shape: BoxShape.circle,
            ),

            child: Icon(
              icon,
              size: 28,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.chevron_right,
            color: Colors.grey,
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
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}