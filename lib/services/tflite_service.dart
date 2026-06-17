import 'dart:math';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class TFLiteService {
  late Interpreter _interpreter;

  final int inputSize = 224;

  final List<String> labels = ["Kaca", "Kertas", "Logam", "Organik", "Plastik"];

  // ======================================
  // LOAD MODEL
  // ======================================
  Future<void> loadModel() async {
    try {
      _interpreter = await Interpreter.fromAsset(
        'assets/model/mobilenet_v2_final_1.tflite',
      );

      print("MODEL BERHASIL DILOAD");

      print("INPUT SHAPE:");
      print(_interpreter.getInputTensor(0).shape);

      print("OUTPUT SHAPE:");
      print(_interpreter.getOutputTensor(0).shape);
    } catch (e) {
      print("ERROR LOAD MODEL:");
      print(e);
    }
  }

  // ======================================
  // PREPROCESS IMAGE
  // ======================================
  List<List<List<List<double>>>> preprocess(img.Image image) {
    img.Image resized = img.copyResize(
      image,
      width: inputSize,
      height: inputSize,
    );

    var input = List.generate(
      1,
      (_) => List.generate(
        3,
        (c) => List.generate(
          inputSize,
          (y) => List.generate(inputSize, (x) {
            final pixel = resized.getPixel(x, y);

            final r = (pixel.r.toDouble() / 127.5) - 1.0;
            final g = (pixel.g.toDouble() / 127.5) - 1.0;
            final b = (pixel.b.toDouble() / 127.5) - 1.0;

            if (c == 0) return r;
            if (c == 1) return g;
            return b;
          }),
        ),
      ),
    );

    return input;
  }

  // ======================================
  // SOFTMAX
  // ======================================
  List<double> softmax(List<double> logits) {
    final maxLogit = logits.reduce(max);

    final exps = logits.map((x) => exp(x - maxLogit)).toList();

    final sumExp = exps.reduce((a, b) => a + b);

    return exps.map((e) => e / sumExp).toList();
  }

  // ======================================
  // PREDICT
  // ======================================
  Map<String, dynamic> predict(img.Image image) {
    try {
      print("PREPROCESS IMAGE");

      final input = preprocess(image);

      print("RUN MODEL");

      var output = List.generate(1, (_) => List.filled(labels.length, 0.0));

      _interpreter.run(input, output);

      print("RAW OUTPUT:");
      print(output);

      // ==============================
      // SOFTMAX
      // ==============================
      final probabilities = softmax(output[0].cast<double>());

      print("PROBABILITIES:");
      print(probabilities);

      // ==============================
      // CARI NILAI TERTINGGI
      // ==============================
      int maxIndex = 0;
      double maxValue = probabilities[0];

      for (int i = 1; i < probabilities.length; i++) {
        if (probabilities[i] > maxValue) {
          maxValue = probabilities[i];
          maxIndex = i;
        }
      }

      // ==============================
      // CONFIDENCE
      // ==============================
      double confidence = maxValue * 100;

      print("LABEL:");
      print(labels[maxIndex]);

      print("CONFIDENCE:");
      print(confidence);

      // ==============================
      // THRESHOLD
      // ==============================
      const double threshold = 60.0;

      if (confidence < threshold) {
        return {
          "label": "Tidak Diketahui",
          "confidence": confidence,
          "raw": probabilities,
        };
      }

      return {
        "label": labels[maxIndex],
        "confidence": confidence,
        "raw": probabilities,
      };
    } catch (e) {
      print("ERROR PREDICT:");
      print(e);

      return {"label": "Error", "confidence": 0.0, "raw": null};
    }
  }
}