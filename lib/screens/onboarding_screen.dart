import 'package:flutter/material.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState
    extends State<OnboardingScreen> {
  final PageController _controller =
      PageController();

  int currentPage = 0;

  final List<Map<String, String>> pages = [
    {
      "image": "assets/images/logo.png",
      "title": "Sehat Itu Mudah",
      "subtitle":
          "Konsultasi Dokter Jadi Lebih Dekat",
    },
    {
      "image":
          "assets/images/onboarding2.png",
      "title": "Konsultasi Lebih Mudah",
      "subtitle":
          "Hubungi dokter tanpa harus datang ke rumah sakit",
    },
    {
      "image":
          "assets/images/onboarding3.png",
      "title": "Booking Jadi Praktis",
      "subtitle":
          "Atur jadwal konsultasi dengan mudah hanya dalam beberapa langkah",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFF5F7FF),

      body: SafeArea(
        child: Column(
          children: [
            /// SKIP
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const LoginScreen(),
                    ),
                  );
                },
                child: const Text("Skip"),
              ),
            ),

            /// PAGE VIEW
            Expanded(
              child: GestureDetector(
                onTap: () {
                  if (currentPage <
                      pages.length - 1) {
                    _controller.nextPage(
                      duration:
                          const Duration(
                        milliseconds: 500,
                      ),
                      curve:
                          Curves.easeInOut,
                    );
                  }
                },

                child: PageView.builder(
                  controller: _controller,

                  physics:
                      const NeverScrollableScrollPhysics(),

                  itemCount:
                      pages.length,

                  onPageChanged:
                      (index) {
                    setState(() {
                      currentPage =
                          index;
                    });
                  },

                  itemBuilder:
                      (context, index) {
                    return Padding(
                      padding:
                          const EdgeInsets
                              .all(24),

                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                        children: [
                          AnimatedScale(
                            duration:
                                const Duration(
                              milliseconds:
                                  500,
                            ),

                            scale:
                                currentPage ==
                                        index
                                    ? 1
                                    : 0.8,

                            child:
                                Image.asset(
                              pages[index]
                                  ["image"]!,
                              height: 250,
                            ),
                          ),

                          const SizedBox(
                              height: 40),

                          AnimatedOpacity(
                            duration:
                                const Duration(
                              milliseconds:
                                  600,
                            ),

                            opacity:
                                currentPage ==
                                        index
                                    ? 1
                                    : 0.5,

                            child: Text(
                              pages[index]
                                  ["title"]!,
                              textAlign:
                                  TextAlign
                                      .center,
                              style:
                                  const TextStyle(
                                fontSize:
                                    28,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),
                          ),

                          const SizedBox(
                              height: 15),

                          AnimatedOpacity(
                            duration:
                                const Duration(
                              milliseconds:
                                  700,
                            ),

                            opacity:
                                currentPage ==
                                        index
                                    ? 1
                                    : 0.5,

                            child: Text(
                              pages[index]
                                  ["subtitle"]!,
                              textAlign:
                                  TextAlign
                                      .center,
                              style:
                                  const TextStyle(
                                color:
                                    Colors.grey,
                                fontSize:
                                    16,
                              ),
                            ),
                          ),

                          const SizedBox(
                              height: 40),

                          if (currentPage !=
                              pages.length -
                                  1)
                            const Text(
                              "Tap layar untuk lanjut",
                              style:
                                  TextStyle(
                                color: Colors
                                    .grey,
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            /// DOT INDICATOR
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.center,

              children: List.generate(
                pages.length,
                (index) =>
                    AnimatedContainer(
                  duration:
                      const Duration(
                    milliseconds: 300,
                  ),

                  margin:
                      const EdgeInsets
                          .all(4),

                  width:
                      currentPage ==
                              index
                          ? 25
                          : 8,

                  height: 8,

                  decoration:
                      BoxDecoration(
                    color:
                        currentPage ==
                                index
                            ? const Color(
                                0xFF4A6CF7)
                            : Colors.grey
                                .shade300,

                    borderRadius:
                        BorderRadius
                            .circular(
                                20),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// BUTTON SIGN IN
            if (currentPage ==
                pages.length - 1)
              Padding(
                padding:
                    const EdgeInsets
                        .symmetric(
                  horizontal: 30,
                ),

                child: SizedBox(
                  width:
                      double.infinity,
                  height: 55,

                  child:
                      ElevatedButton(
                    onPressed: () {
                      Navigator
                          .pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const LoginScreen(),
                        ),
                      );
                    },

                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          const Color(
                              0xFF4A6CF7),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    15),
                      ),
                    ),

                    child: const Text(
                      "Sign In",
                      style:
                          TextStyle(
                        color: Colors
                            .white,
                        fontWeight:
                            FontWeight
                                .bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}