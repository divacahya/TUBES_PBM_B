import 'package:flutter/material.dart';
import '../profil/dokter_profile_screen.dart';
import '../widgets/bottom_navbar.dart';

class DokterPenyakitDalamScreen extends StatefulWidget {
  const DokterPenyakitDalamScreen({super.key});

  @override
  State<DokterPenyakitDalamScreen> createState() =>
      _DokterPenyakitDalamScreenState();
}

class _DokterPenyakitDalamScreenState
    extends State<DokterPenyakitDalamScreen> {

  String searchText = "";

  final List<Map<String, String>> dokterList = [
    {
      "nama": "dr. Galuh Aufa, Sp.PD",
      "foto": "assets/images/dokter1.png",
    },
    {
      "nama": "dr. Khanaya Zahra, Sp.PD",
      "foto": "assets/images/dokter2.png",
    },
    {
      "nama": "dr. Falyza Az-Zahara, Sp.PD",
      "foto": "assets/images/dokter3.png",
    },
    {
      "nama": "dr. Andi Prasetyo, Sp.PD",
      "foto": "assets/images/dokter4.png",
    },
    {
      "nama": "dr. Budi Santoso, Sp.PD",
      "foto": "assets/images/dokter5.png",
    },
  ];

  @override
  Widget build(BuildContext context) {

    final filteredDoctors = dokterList.where((dokter) {

      return dokter["nama"]!
          .toLowerCase()
          .contains(
            searchText.toLowerCase(),
          );

    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: Column(
          children: [

            /// HEADER
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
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
                        "Dokter Penyakit Dalam",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Image.asset(
                    "assets/images/logo.png",
                    height: 40,
                    errorBuilder:
                        (_, __, ___) =>
                            const Icon(
                      Icons.local_hospital,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),

            /// SEARCH
            Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Container(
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

                  decoration:
                      const InputDecoration(
                    border: InputBorder.none,
                    prefixIcon: Icon(
                      Icons.search,
                    ),
                    hintText: "Cari dokter",
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// LIST DOKTER
            Expanded(
              child: ListView.builder(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                itemCount:
                    filteredDoctors.length,

                itemBuilder:
                    (context, index) {

                  final dokter =
                      filteredDoctors[index];

                  return dokterItem(
                    dokter["nama"]!,
                    dokter["foto"]!,
                  );
                },
              ),
            ),
          ],
        ),
      ),

      /// BOTTOM NAVIGATION
bottomNavigationBar: BottomNavbar(
  currentIndex: 2,
  namaUser: "Ghifar",
),
    );
  }

Widget dokterItem(
  String nama,
  String foto,
) {
  return InkWell(
    borderRadius: BorderRadius.circular(15),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DokterProfileScreen(
            nama: nama,
            spesialis: "Spesialis Penyakit Dalam",
            harga: "Rp150.000",
            foto: foto,
          ),
        ),
      );
    },
    child: Container(
      margin: const EdgeInsets.only(
        bottom: 15,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundImage: AssetImage(foto),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  nama,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  "Spesialis Penyakit Dalam",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 5),

                Row(
                  children: const [
                    Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 18,
                    ),
                    SizedBox(width: 4),
                    Text(
                      "4.9",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            size: 18,
            color: Colors.grey,
          ),
        ],
      ),
    ),
  );
}
}