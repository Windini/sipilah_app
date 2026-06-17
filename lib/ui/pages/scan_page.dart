import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:sipilah_app/services/database_helper.dart';
import 'package:sipilah_app/services/tflite_service.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  final TFLiteService tflite = TFLiteService();

  File? _image;

  String label = "-";
  String confidence = "-";

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    loadModel();
  }

  // ======================================
  // LOAD MODEL
  // ======================================
  Future<void> loadModel() async {
    try {
      await tflite.loadModel();

      print("MODEL BERHASIL DILOAD");
    } catch (e) {
      print("ERROR LOAD MODEL:");
      print(e);
    }
  }

  // ======================================
  // PICK IMAGE
  // ======================================
  Future<void> pickImage(ImageSource source) async {
    try {
      final picker = ImagePicker();

      final pickedFile = await picker.pickImage(source: source);

      if (pickedFile == null) {
        return;
      }

      setState(() {
        _image = File(pickedFile.path);

        isLoading = true;
      });

      await predictImage(_image!);
    } catch (e) {
      print("ERROR PICK IMAGE:");
      print(e);

      setState(() {
        isLoading = false;
      });
    }
  }

  // ======================================
  // PREDICT IMAGE
  // ======================================
  Future<void> predictImage(File imageFile) async {
    try {
      print("========== MULAI ==========");

      // ======================================
      // DECODE IMAGE
      // ======================================
      img.Image? image = img.decodeImage(imageFile.readAsBytesSync());

      if (image == null) {
        throw Exception("Image null");
      }

      // ======================================
      // PREDICT
      // ======================================
      final result = tflite.predict(image);

      print("HASIL PREDICT:");
      print(result);

      final detectedLabel = result['label'].toString();

      double confidenceValue = double.parse(result['confidence'].toString());

      // ======================================
      // CONVERT %
      // ======================================
      if (confidenceValue <= 1.0) {
        confidenceValue *= 100;
      }

      final formattedConfidence = confidenceValue.toStringAsFixed(2);

      // ======================================
      // SAVE SQLITE
      // ======================================
      final id = await DatabaseHelper.instance.insertScan({
        "image": imageFile.path,

        "nama": detectedLabel,

        "confidence": formattedConfidence,

        "tanggal": DateFormat('dd MMM yyyy, HH:mm').format(DateTime.now()),
      });

      print("INSERT BERHASIL");
      print(id);

      print("SAVE SQLITE SUCCESS");

      // ======================================
      // UPDATE UI
      // ======================================
      if (mounted) {
        setState(() {
          label = detectedLabel;

          confidence = formattedConfidence;

          isLoading = false;
        });

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Scan berhasil disimpan")));
      }
    } catch (e) {
      print("ERROR PREDICT:");
      print(e);

      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // ======================================
  // UI
  // ======================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan Sampah"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            // ======================================
            // IMAGE
            // ======================================
            Container(
              height: 250,

              width: double.infinity,

              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),

                borderRadius: BorderRadius.circular(12),
              ),

              child: _image == null
                  ? const Center(child: Text("Belum ada gambar"))
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(12),

                      child: Image.file(_image!, fit: BoxFit.cover),
                    ),
            ),

            const SizedBox(height: 20),

            // ======================================
            // RESULT
            // ======================================
            isLoading
                ? const CircularProgressIndicator()
                : Column(
                    children: [
                      const Text(
                        "Jenis Sampah",

                        style: TextStyle(fontSize: 16),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        label.toUpperCase(),

                        style: const TextStyle(
                          fontSize: 22,

                          fontWeight: FontWeight.bold,

                          color: Colors.green,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Confidence: $confidence%",

                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),

            const Spacer(),

            // ======================================
            // BUTTON
            // ======================================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                ElevatedButton.icon(
                  onPressed: () => pickImage(ImageSource.camera),

                  icon: const Icon(Icons.camera),

                  label: const Text("Kamera"),
                ),

                ElevatedButton.icon(
                  onPressed: () => pickImage(ImageSource.gallery),

                  icon: const Icon(Icons.image),

                  label: const Text("Galeri"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}