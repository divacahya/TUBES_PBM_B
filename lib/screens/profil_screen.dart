import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../widgets/bottom_navbar.dart';
import 'login_screen.dart';

class ProfilScreen extends StatelessWidget {
  final String namaUser;

  const ProfilScreen({
    super.key,
    required this.namaUser,
  });

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xffF6F8FC),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              /// HEADER

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      const Text(
                        "Profil Saya",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff1F2B4D),
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "Kelola informasi akun Anda",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  Image.asset(
                    "assets/images/logo.png",
                    height: 50,

                    errorBuilder:
                        (_, __, ___) =>
                            const Icon(
                      Icons.local_hospital,
                      size: 55,
                      color: Color(0xff4A6CF7),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              /// PROFILE CARD

              Container(

                width: double.infinity,

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(20),

                  boxShadow: [

                    BoxShadow(
                      color: Colors.blue.withOpacity(.08),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),

                  ],
                ),

                child: Row(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Stack(

                      children: [

                        CircleAvatar(

                          radius: 50,

                          backgroundColor:
                              const Color(0xffEAF1FF),

                          child: const Icon(
                            Icons.person,
                            size: 50,
                            color: Color(0xff4A6CF7),
                          ),
                        ),

                        Positioned(

                          bottom: 0,

                          right: 0,

                          child: Container(

                            width: 40,

                            height: 40,

                            
                            

                          ),
                        )
                      ],
                    ),

                    const SizedBox(width: 20),

                    Expanded(

                      child: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Text(

                            namaUser,

                            style: const TextStyle(

                              fontSize: 20,

                              fontWeight:
                                  FontWeight.bold,

                            ),
                          ),

                          const SizedBox(height: 8),

                         

                          const SizedBox(height: 18),

                          Container(

                            padding: const EdgeInsets.symmetric(

                              horizontal: 16,

                              vertical: 10,

                            ),

                            decoration: BoxDecoration(

                              color:
                                  const Color(0xffEDF4FF),

                              borderRadius:
                                  BorderRadius.circular(40),

                            ),

                            child: const Row(

                              mainAxisSize:
                                  MainAxisSize.min,

                              children: [

                                Icon(

                                  Icons.verified,

                                  color: Color(0xff4A6CF7),

                                  size: 20,

                                ),

                                SizedBox(width: 8),

                                Text(

                                  "Akun Terverifikasi",

                                  style: TextStyle(

                                    color:
                                        Color(0xff4A6CF7),

                                    fontWeight:
                                        FontWeight.bold,

                                  ),
                                )

                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              /// SECURITY CAR

              const Text(

                "Menu",

                style: TextStyle(

                  fontSize: 20,

                  fontWeight: FontWeight.bold,

                ),
              ),

              const SizedBox(height: 20),

              profileMenu(
                context,
                icon: Icons.logout_rounded,
                title: "Logout",  
                subtitle: "Keluar dari akun Anda",
                iconColor: Colors.red,
                onTap: () async {

                  final confirm =
                      await showDialog<bool>(

                    context: context,

                    builder: (_) => AlertDialog(

                      title: const Text("Logout"),

                      content: const Text(
                        "Apakah Anda yakin ingin keluar dari akun ini?",
                      ),

                      actions: [

                        TextButton(
                          onPressed: () {
                            Navigator.pop(context, false);
                          },
                          child: const Text("Batal"),
                        ),

                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context, true);
                          },
                          child: const Text("Logout"),
                        ),

                      ],
                    ),
                  );

                  if (confirm == true) {

                    await Supabase.instance.client.auth.signOut();

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(),
                      ),
                      (route) => false,
                    );
                  }
                },
              ),

              const SizedBox(height: 35),

              Container(

                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(28),

                  boxShadow: [

                    BoxShadow(
                      color: Colors.grey.withOpacity(.08),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),

                  ],
                ),

                child: Row(

                  children: [

                    Container(

                      width: 110,

                      height: 110,

                      decoration: BoxDecoration(

                        color: Colors.blue.shade50,

                        borderRadius:
                            BorderRadius.circular(22),

                      ),

                      child: const Icon(

                        Icons.health_and_safety,

                        size: 65,

                        color: Color(0xff4A6CF7),

                      ),
                    ),

                    const SizedBox(width: 20),

                    const Expanded(

                      child: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Text(

                            "Kami Peduli Kesehatan Anda",

                            style: TextStyle(

                              fontSize: 21,

                              fontWeight: FontWeight.bold,

                            ),
                          ),

                          SizedBox(height: 10),

                          Text(

                            "Medical Health Center siap memberikan pelayanan terbaik untuk Anda dan keluarga.",

                            style: TextStyle(

                              color: Colors.grey,

                              height: 1.5,

                            ),
                          ),

                        ],
                      ),
                    ),

                  ],
                ),
              ),

              const SizedBox(height: 30),

            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavbar(
        currentIndex: 3,
        namaUser: namaUser,
      ),
    );
  }
  Widget profileMenu(
  BuildContext context, {
  required IconData icon,
  required String title,
  required String subtitle,
  required VoidCallback onTap,
  Color iconColor = const Color(0xff4A6CF7),
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(22),
    child: Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.08),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Row(
        children: [

          CircleAvatar(
            radius: 28,
            backgroundColor: const Color(0xffEEF4FF),

            child: Icon(
              icon,
              color: iconColor,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                  ),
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
