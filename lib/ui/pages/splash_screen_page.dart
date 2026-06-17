import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sipilah_app/shared/size_config.dart';
import 'package:sipilah_app/shared/theme.dart';


class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({Key? key}) : super(key: key);

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  @override
  void initState() {
    super.initState();
    _navigateFromSplash();
  }

  Future<void> _navigateFromSplash() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int screen = prefs.getInt('screen') ?? 0;

    // Delay 5 detik
    await Future.delayed(const Duration(seconds: 5));
    

    if (screen == 0) {
      Navigator.pushReplacementNamed(context, '/onboarding');
    } else {
      Navigator.pushReplacementNamed(context, '/main');
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFF3E7C47),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/logo_sipilah.png',
                      width: getProportionateScreenWidth(150),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      'SiPilah',
                      style: latoTextStyle.copyWith(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Container(
                      width: 150,
                      height: 2,
                      color: const Color.fromARGB(255, 255, 255, 255),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Deteksi dan Klasifikasi Sampah',
                      style: latoTextStyle.copyWith(
                        fontSize: 15,
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                  ],
                ),
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 80),
                  child: Lottie.asset(
                    'assets/loading2.json',
                    height: getProportionateScreenHeight(80),
                  ),
                ),
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  child: Text(
                    '© 2026 SiPilah',
                    style: latoTextStyle.copyWith(
                      fontSize: 12,
                      color: const Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}