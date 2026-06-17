import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import 'package:sipilah_app/models/riwayat_model.dart';

class RiwayatProvider with ChangeNotifier {
  List<RiwayatModel> riwayatList = [];

  // =====================================
  // GET RIWAYAT
  // =====================================
  Future<void> getRiwayat() async {
    try {
      final box = Hive.box('riwayat_scan');

      riwayatList = box.values.map((item) {
        return RiwayatModel(
          image: item['image']?.toString() ?? '',

          nama: item['nama']?.toString() ?? '',

          tanggal: item['tanggal']?.toString() ?? '',

          confidence: double.parse(item['confidence'].toString()),
        );
      }).toList();

      // terbaru di atas
      riwayatList = riwayatList.reversed.toList();

      notifyListeners();
    } catch (e) {
      print("ERROR GET RIWAYAT:");
      print(e);
    }
  }

  // =====================================
  // TAMBAH RIWAYAT
  // =====================================
  Future<void> tambahRiwayat(RiwayatModel riwayat) async {
    try {
      final box = Hive.box('riwayat_scan');

      await box.add({
        'image': riwayat.image,

        'nama': riwayat.nama,

        'tanggal': riwayat.tanggal,

        'confidence': riwayat.confidence,
      });

      await getRiwayat();
    } catch (e) {
      print("ERROR TAMBAH RIWAYAT:");
      print(e);
    }
  }

  // =====================================
  // CLEAR
  // =====================================
  Future<void> clearRiwayat() async {
    final box = Hive.box('riwayat_scan');

    await box.clear();

    riwayatList.clear();

    notifyListeners();
  }

  // =====================================
  // GETTER
  // =====================================
  List<RiwayatModel> get riwayat => riwayatList;
}