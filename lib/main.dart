import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:sipilah_app/firebase_options.dart';
import 'package:sipilah_app/provider/article_page_provider.dart';
import 'package:sipilah_app/services/notification_service.dart';
import 'package:sipilah_app/ui/pages/home/main_page.dart';
import 'package:sipilah_app/ui/pages/home/riwayat_page.dart';
import 'package:sipilah_app/ui/pages/onboarding_screen_page.dart';
import 'package:sipilah_app/ui/pages/scan_page.dart';
import 'package:sipilah_app/ui/pages/splash_screen_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // FIREBASE
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // NOTIFICATION
  await NotificationService.init();
  // IZIN NOTIF
  await Permission.notification.request();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) {
            final provider = ArticlePageProvider();
            provider.ambilArtikel();
            return provider;
          },
        ),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreenPage(),
          '/onboarding': (context) => const OnBoardingPage(),
          '/main': (context) => const MainPage(),
          '/scan': (context) => const ScanPage(),
          '/riwayat': (context) => const RiwayatPage(),
        },
      ),
    );
  }
}