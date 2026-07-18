class BookingModel {

  final int id;

  final String namaPasien;

  final String umur;

  final String keluhan;

  final String namaDokter;

  final String spesialis;

  final String tanggal;

  final String jam;

  final String harga;

  final String status;

  BookingModel({

    required this.id,

    required this.namaPasien,

    required this.umur,

    required this.keluhan,

    required this.namaDokter,

    required this.spesialis,

    required this.tanggal,

    required this.jam,

    required this.harga,

    required this.status,

  });

  factory BookingModel.fromJson(
      Map<String,dynamic> json){

    return BookingModel(

      id: json["id"],

      namaPasien: json["nama_pasien"],

      umur: json["umur"],

      keluhan: json["keluhan"],

      namaDokter: json["nama_dokter"],

      spesialis: json["spesialis"],

      tanggal: json["tanggal"],

      jam: json["jam"],

      harga: json["harga"],

      status: json["status"],

    );

  }

}