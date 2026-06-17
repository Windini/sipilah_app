import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sipilah_app/ui/pages/loading_page.dart';
import 'package:sipilah_app/ui/pages/scan_page.dart';
import 'package:sipilah_app/services/database_helper.dart';
import 'package:sipilah_app/ui/pages/home/riwayat_page.dart';

class PreviewScanPage extends StatefulWidget {
  final File? image;
  final int state; // 1 = kamera, 2 = galeri

  const PreviewScanPage({
    super.key,
    required this.image,
    required this.state,
  });

  @override
  State<PreviewScanPage> createState() => _PreviewScanPageState();
}

class _PreviewScanPageState extends State<PreviewScanPage> {
  File? _image;

  @override
  void initState() {
    super.initState();
    _image = widget.image;
  }

  // ================= PICK ULANG GAMBAR =================
  Future<void> _pickImage() async {
    final picker = ImagePicker();

    final pickedFile = await picker.pickImage(
      source: widget.state == 1
          ? ImageSource.camera
          : ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  // ================= NAVIGASI KE LOADING =================
  void _scanNow() {
    if (_image == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LoadingPage(image: _image!),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        centerTitle: true,
        title: const Text(
          "Preview Scan",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      // ================= BODY =================
      body: Column(
        children: [
          const SizedBox(height: 20),

          // ================= GAMBAR =================
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.grey[300],
                boxShadow: [
                  BoxShadow(
                    blurRadius: 8,
                    color: Colors.black.withOpacity(0.1),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: _image == null
                    ? const Center(
                        child: Text("Gambar tidak tersedia"),
                      )
                    : Image.file(
                        _image!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ================= BUTTON GANTI =================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _pickImage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF66BB6A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Ganti Gambar",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ================= BUTTON SCAN =================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _scanNow,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Scan Sekarang",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}