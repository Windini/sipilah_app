import 'package:flutter/material.dart';
import 'package:sipilah_app/ui/pages/home/article_page.dart';
import 'package:sipilah_app/ui/pages/home/home_page.dart';
import 'package:sipilah_app/ui/pages/home/riwayat_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  List<Widget> get pages => [
    const HomePage(),
    const ArticlePage(),
    const RiwayatPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2E7D32),
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Artikel Edukasi'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat Scan'),
        ],
      ),
    );
  }
}