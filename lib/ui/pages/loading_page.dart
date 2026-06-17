import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:intl/intl.dart';

import '../../services/database_helper.dart';
import '../../services/tflite_service.dart';
import 'result_page.dart';

class LoadingPage extends StatefulWidget {
  final File image;

  const LoadingPage({super.key, required this.image});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  final TFLiteService tflite = TFLiteService();

  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      runDetection();
    });
  }

  // ======================================
  // DETEKSI GAMBAR
  // ======================================
  Future<void> runDetection() async {
    // Mencegah proses berjalan dua kali
    if (_isProcessing) return;

    _isProcessing = true;

    try {
      print("RUN DETECTION");

      // Loading 5 detik
      await Future.delayed(const Duration(seconds: 5));

      // Load model
      await tflite.loadModel();

      // Decode image
      final bytes = widget.image.readAsBytesSync();

      final decodedImage = img.decodeImage(bytes);

      if (decodedImage == null) {
        _showError("Gagal membaca gambar");
        return;
      }

      // Prediksi
      final result = tflite.predict(decodedImage);

      print("DEBUG RESULT:");
      print(result);

      if (result["label"] == null) {
        _showError("Hasil deteksi kosong");
        return;
      }

      // ======================================
      // AMBIL DATA
      // ======================================
      final detectedLabel = result["label"].toString();

      final confidence = double.parse(result["confidence"].toString());

      // ======================================
      // SAVE SQLITE
      // ======================================
      final id = await DatabaseHelper.instance.insertScan({
        "image": widget.image.path,
        "nama": detectedLabel,
        "confidence": confidence.toStringAsFixed(2),
        "tanggal": DateFormat('dd MMM yyyy, HH:mm').format(DateTime.now()),
      });

      print("INSERT SQLITE:");
      print(id);

      if (!mounted) return;

      // ======================================
      // NAVIGATE
      // ======================================
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultPage(image: widget.image, result: result),
        ),
      );
    } catch (e) {
      print("ERROR DETEKSI:");
      print(e);

      _showError("Gagal memproses gambar: $e");
    } finally {
      _isProcessing = false;
    }
  }

  // ======================================
  // ERROR
  // ======================================
  void _showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Error"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  // ======================================
  // UI LOADING
  // ======================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo / Icon
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Icon(
                  Icons.recycling,
                  size: 80,
                  color: Color(0xFF2E7D32),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "SiPilah",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Menganalisis Jenis Sampah...",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),

              const SizedBox(height: 40),

              const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 4,
              ),

              const SizedBox(height: 20),

              const Text(
                "Mohon tunggu sebentar",
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}