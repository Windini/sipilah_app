import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sipilah_app/provider/article_page_provider.dart';
import 'package:sipilah_app/ui/pages/home/article_page.dart';
import 'package:sipilah_app/models/article_model.dart';
import 'package:sipilah_app/ui/pages/detail_article_page.dart';
import 'package:sipilah_app/ui/pages/home/main_page.dart';
import 'package:sipilah_app/ui/pages/preview_scan_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // ================= IMAGE PICKER ================
  Future<void> _openCamera(BuildContext context) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PreviewScanPage(
            image: File(image.path),
            state: 1, // kamera
          ),
        ),
      );
    }
  }

  Future<void> _openGallery(BuildContext context) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PreviewScanPage(
            image: File(image.path),
            state: 2, // galeri
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // APP BAR
          SliverAppBar(
            pinned: true,
            backgroundColor: const Color(0xFF2E7D32),
            title: const Text(
              "Beranda",
              style: TextStyle(
                color: Color.fromARGB(255, 255, 255, 255),
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ================= HEADER HIJAU =================
                Container(
                  color: const Color(0xFF2E7D32),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.25),
                                const Color.fromARGB(0, 208, 206, 206),
                                Colors.white.withValues(alpha: 0.7),
                              ],
                            ),
                          ),
                          child: Column(
                            children: [
                              // gambar ilustrasi
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(16),
                                ),
                                child: Stack(
                                  children: [
                                    Image.asset(
                                      'assets/home.png',
                                      height: 200,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 12),

                              // icon jenis sampah
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  _IconSampah(
                                    color: Colors.green,
                                    icon: Icons.recycling,
                                  ),
                                  SizedBox(width: 8),
                                  _IconSampah(
                                    color: Colors.orange,
                                    icon: Icons.warning,
                                  ),
                                  SizedBox(width: 8),
                                  _IconSampah(
                                    color: Colors.red,
                                    icon: Icons.delete,
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),

                // ================= CARD PUTIH =================
                Transform.translate(
                  offset: const Offset(0, -20),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 10,
                          color: Colors.black.withOpacity(0.1),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Halo!",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text("Deteksi sampah sekarang"),

                        const SizedBox(height: 20),

                        Row(
                          children: [
                            Expanded(
                              child: _TombolScan(
                                icon: Icons.camera_alt,
                                label: "Kamera",
                                onTap: () => _openCamera(context),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _TombolScan(
                                icon: Icons.photo,
                                label: "Galeri",
                                onTap: () => _openGallery(context),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // ================= ARTIKEL EDUKASI =================
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Artikel Edukasi",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ArticlePage(),
                            ),
                          );
                        },
                        child: const Text(
                          "Lihat Semua",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(
                  height: 160,
                  child: Consumer<ArticlePageProvider>(
                    builder: (context, provider, _) {
                      return ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        children: provider.articles.map((article) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        DetailArticlePage(article: article),
                                  ),
                                );
                              },
                              child: _CardArtikel(
                                image: article.image,
                                title: article.title,
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================= WIDGET TAMBAHAN =================

class _IconSampah extends StatelessWidget {
  final Color color;
  final IconData icon;

  const _IconSampah({required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }
}

class _TombolScan extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _TombolScan({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFE8F5E9),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.green),
            const SizedBox(height: 8),
            Text(label),
          ],
        ),
      ),
    );
  }
}

// ================= WIDGET TAMBAHAN =================

class _CardArtikel extends StatelessWidget {
  final String image;
  final String title;

  const _CardArtikel({required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(blurRadius: 6, color: Colors.black.withOpacity(0.1)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // GAMBAR
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              image,
              height: 90,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // TITLE
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}