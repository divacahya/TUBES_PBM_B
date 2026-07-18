import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../screens/qris_payment_screen.dart';
import 'package:intl/intl.dart';

class BookingDokterScreen extends StatefulWidget {
  final String namaDokter;
  final String spesialis;
  final String harga;
  final String foto;

  const BookingDokterScreen({
    super.key,
    required this.namaDokter,
    required this.spesialis,
    required this.harga,
    required this.foto,
  });

  @override
  State<BookingDokterScreen> createState() =>
      _BookingDokterScreenState();
}

class _BookingDokterScreenState
    extends State<BookingDokterScreen> {

  final supabase = Supabase.instance.client;

  final namaController = TextEditingController();
  final umurController = TextEditingController();
  final keluhanController = TextEditingController();

  late String selectedDate;
  String selectedTime = "09.00";

  late List<String> dates;

  final List<String> times = [
    "08.00",
    "09.00",
    "10.00",
    "11.00",
    "13.00",
    "14.00",
    "15.00",
    "16.00",
  ];

    @override
    void initState() {
      super.initState();

      final now = DateTime.now();

      selectedDate = DateFormat(
        'dd MMMM yyyy',
        'id_ID',
      ).format(now);

      dates = List.generate(
        5,
        (index) {
          return DateFormat(
            'dd MMM',
            'id_ID',
          ).format(
            now.add(
              Duration(days: index),
            ),
          );
        },
      );
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FF),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Booking Konsultasi",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme:
            const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            /// CARD DOKTER
            Container(
              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),

              child: Row(
                children: [

                  CircleAvatar(
                    radius: 35,
                    backgroundImage:
                        AssetImage(widget.foto),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          widget.namaDokter,
                          style: const TextStyle(
                            fontWeight:
                                FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          widget.spesialis,
                          style: const TextStyle(
                            color: Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 18,
                            ),
                            SizedBox(width: 5),
                            Text("4.9"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Pilih Tanggal",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dates.length,

                itemBuilder: (context, index) {

                  final date = dates[index];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDate = date;
                      });
                    },

                    child: Container(
                      margin:
                          const EdgeInsets.only(
                        right: 10,
                      ),

                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),

                      decoration: BoxDecoration(
                        color: selectedDate == date
                            ? const Color(
                                0xFF4A6CF7)
                            : Colors.white,

                        borderRadius:
                            BorderRadius.circular(
                                12),
                      ),

                      child: Text(
                        date,
                        style: TextStyle(
                          color:
                              selectedDate == date
                                  ? Colors.white
                                  : Colors.black,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Pilih Jam",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              runSpacing: 10,

              children: times.map((time) {

                return ChoiceChip(
                  label: Text(time),

                  selected:
                      selectedTime == time,

                  onSelected: (_) {
                    setState(() {
                      selectedTime = time;
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            const Text(
              "Data Pasien",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: namaController,
              decoration: InputDecoration(
                hintText: "Nama Lengkap",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: umurController,
              keyboardType:
                  TextInputType.number,
              decoration: InputDecoration(
                hintText: "Umur",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: keluhanController,
              maxLines: 4,

              decoration: InputDecoration(
                hintText: "Keluhan Pasien",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 25),

Container(
  padding: const EdgeInsets.all(18),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      Row(
        children: const [
          Icon(
            Icons.receipt_long,
            color: Color(0xFF4A6CF7),
          ),
          SizedBox(width: 8),
          Text(
            "Ringkasan Booking",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),

      const SizedBox(height: 20),

      _infoItem(
        Icons.person,
        "Dokter",
        widget.namaDokter,
      ),

      const Divider(height: 25),

      _infoItem(
        Icons.calendar_today,
        "Tanggal",
        selectedDate,
      ),

      const Divider(height: 25),

      _infoItem(
        Icons.access_time,
        "Jam Konsultasi",
        selectedTime,
      ),

      const Divider(height: 25),

      Row(
        children: [

          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius:
                  BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.payments,
              color: Colors.green,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: const [

                Text(
                  "Biaya Konsultasi",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),

                SizedBox(height: 4),
              ],
            ),
          ),

          Text(
            widget.harga,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    ],
  ),
),

const SizedBox(height: 25),

Container(
  padding: const EdgeInsets.all(15),
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [
        Color(0xFF4A6CF7),
        Color(0xFF6F8DFF),
      ],
    ),
    borderRadius: BorderRadius.circular(18),
  ),
  child: Row(
    children: const [
      Icon(
        Icons.info_outline,
        color: Colors.white,
      ),
      SizedBox(width: 10),
      Expanded(
        child: Text(
          "Pastikan data pasien sudah benar sebelum melakukan booking.",
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
          ),
        ),
      ),
    ],
  ),
),

const SizedBox(height: 25),

SizedBox(
  width: double.infinity,
  height: 58,

  child: ElevatedButton.icon(
onPressed: () async {

  if (namaController.text.isEmpty ||
      umurController.text.isEmpty ||
      keluhanController.text.isEmpty) {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Mohon lengkapi data pasien.",
        ),
      ),
    );

    return;
  }

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => QrisPaymentScreen(
        namaDokter: widget.namaDokter,
        spesialis: widget.spesialis,
        tanggal: selectedDate,
        jam: selectedTime,
        harga: widget.harga,
        foto: widget.foto,

        namaPasien: namaController.text,
        umur: umurController.text,
        keluhan: keluhanController.text,
      ),
    ),
  );
},
    icon: const Icon(
      Icons.check_circle,
      color: Colors.white,
    ),

    label: const Text(
      "Konfirmasi Booking",
      style: TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    ),

    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF4A6CF7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      elevation: 3,
    ),
  ),

),
],
),
),
);
} 

Widget _infoItem(
  IconData icon,
  String title,
  String value,
) {
  return Row(
    children: [

      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFEFF3FF),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: const Color(0xFF4A6CF7),
          size: 20,
        ),
      ),

      const SizedBox(width: 12),

      Expanded(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
}