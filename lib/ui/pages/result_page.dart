import 'dart:io';
import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final File image;
  final Map<String, dynamic> result;

  const ResultPage({super.key, required this.image, required this.result});

  @override
  Widget build(BuildContext context) {
    final label = result['label'] as String;
    final confidence = result['confidence'] as double;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Hasil Deteksi",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF2E7D32),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      backgroundColor: const Color(0xFFF5F5F5),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // GAMBAR
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(
                image,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // HASIL
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 6,
                    color: Colors.black.withOpacity(0.1),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text("Jenis Sampah", style: TextStyle(fontSize: 14)),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "Akurasi: ${confidence.toStringAsFixed(2)}%",
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // BUTTON ULANGI
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                ),
                child: const Text("Scan Lagi"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}