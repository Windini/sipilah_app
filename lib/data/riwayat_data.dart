import 'package:flutter/material.dart';

class RiwayatData {
  // DATA RIWAYAT
  static List<Map<String, dynamic>> riwayat = [];

  // REALTIME UPDATE
  static ValueNotifier<List<Map<String, dynamic>>> riwayatNotifier =
      ValueNotifier([]);
}