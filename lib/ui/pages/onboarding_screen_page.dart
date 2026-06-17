import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sipilah_app/shared/theme.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({Key? key}) : super(key: key);

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> data = [
    {
      "title": "Deteksi Sampah dengan AI",
      "desc":
          "Arahkan kamera ke sampah dan biarkan aplikasi mengklasifikasi secara otomatis",
      "image": "assets/onboarding/onboarding_1.png"
    },
    {
      "title": "Dukung Lingkungan",
      "desc":
          "Pilih pengelolaan sampah yang tepat untuk masa depan yang lebih hijau",
      "image": "assets/onboarding/onboarding_2.png"
    },
    {
      "title": "Mulai Sekarang",
      "desc":
          "Yuk jadi bagian dari perubahan bersama SiPilah",
      "image": "assets/onboarding/onboarding_3.png"
    },
  ];

  Future<void> _saveOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('screen', 1);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        body: Container(
          color: primaryColor,
          child: PageView.builder(
            controller: _controller,
            itemCount: data.length,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),

                      // 🔹 LEWATI
                      Align(
                        alignment: Alignment.topRight,
                        child: GestureDetector(
                          onTap: () async {
                            await _saveOnboarding();
                            Navigator.pushReplacementNamed(context, '/main');
                          },
                          child: Text(
                            "Lewati",
                            style: latoTextStyle.copyWith(
                              color: const Color.fromARGB(255, 255, 255, 255),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // 🔹 TITLE
                      Text(
                        data[index]["title"]!,
                        textAlign: TextAlign.center,
                        style: latoTextStyle.copyWith(
                          fontSize: 22,
                          fontWeight: weightBold,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // 🔹 DESC
                      Text(
                        data[index]["desc"]!,
                        textAlign: TextAlign.center,
                        style: latoTextStyle.copyWith(
                          fontSize: 14,
                          color: const Color.fromARGB(255, 255, 255, 255),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // 🔹 IMAGE
                      Expanded(
                        child: Image.asset(
                          data[index]["image"]!,
                          fit: BoxFit.contain,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // 🔹 INDICATOR
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          data.length,
                          (i) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: currentIndex == i ? 16 : 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: currentIndex == i
                                  ? secondaryColor
                                  : secondaryColor.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // 🔹 BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2FAE66),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () async {
                            if (index == data.length - 1) {
                              await _saveOnboarding();
                              Navigator.pushReplacementNamed(context, '/main');
                            } else {
                              _controller.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                index == data.length - 1
                                    ? "Ayo Mulai"
                                    : "Lanjutkan",
                                style: latoTextStyle.copyWith(
                                  color: whiteColor,
                                  fontWeight: weightSemiBold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward,
                                  color: Colors.white, size: 16)
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}