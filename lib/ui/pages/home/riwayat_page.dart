import 'dart:io';
import 'package:flutter/material.dart';
import 'package:sipilah_app/services/database_helper.dart';
import 'package:sipilah_app/ui/pages/home/main_page.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  List<Map<String, dynamic>> dataList = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  void activate() {
    super.activate();
    loadData();
  }

  // ======================================
  // LOAD SQLITE
  // ======================================
  Future<void> loadData() async {
    final data = await DatabaseHelper.instance.getAllScan();

    print("DATA SQLITE:");
    print(data);

    if (!mounted) return;

    setState(() {
      dataList = data;
      isLoading = false;
    });
  }

  // =====================================
  // DELETE DATA
  // =====================================
  Future<void> deleteData(int id) async {
    await DatabaseHelper.instance.deleteScan(id);

    await loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const MainPage()),
              (route) => false,
            );
          },
        ),
        centerTitle: true,
        title: const Text(
          "Riwayat Scan",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      backgroundColor: const Color(0xFFF5F5F5),

      body: isLoading
          // LOADING
          ? const Center(child: CircularProgressIndicator())
          // KOSONG
          : dataList.isEmpty
          ? const Center(child: Text("Belum ada riwayat scan"))
          // ADA DATA
          : RefreshIndicator(
              onRefresh: loadData,

              child: GridView.builder(
                padding: const EdgeInsets.all(16),

                itemCount: dataList.length,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),

                itemBuilder: (context, index) {
                  final data = dataList[index];

                  final imagePath = data['image']?.toString() ?? "";

                  return Container(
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
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        // IMAGE
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),

                          child: imagePath.isNotEmpty
                              ? Image.file(
                                  File(imagePath),

                                  height: 120,

                                  width: double.infinity,

                                  fit: BoxFit.cover,

                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      height: 120,

                                      color: Colors.grey[300],

                                      child: const Icon(Icons.image, size: 40),
                                    );
                                  },
                                )
                              : Container(
                                  height: 120,

                                  color: Colors.grey[300],

                                  child: const Icon(Icons.image, size: 40),
                                ),
                        ),

                        // TEXT
                        Padding(
                          padding: const EdgeInsets.all(10),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                data['nama'] ?? "-",

                                maxLines: 1,

                                overflow: TextOverflow.ellipsis,

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,

                                  fontSize: 14,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                data['tanggal'] ?? "-",

                                style: const TextStyle(
                                  fontSize: 11,

                                  color: Colors.grey,
                                ),
                              ),

                              const SizedBox(height: 6),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,

                                children: [
                                  Text(
                                    "${data['confidence']}%",
                                    style: const TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  InkWell(
                                    onTap: () async {
                                      final result = await showDialog<bool>(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: const Text("Hapus Riwayat"),
                                          content: const Text(
                                            "Apakah Anda yakin ingin menghapus riwayat ini?",
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context, false),
                                              child: const Text("Batal"),
                                            ),
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context, true),
                                              child: const Text("Hapus"),
                                            ),
                                          ],
                                        ),
                                      );

                                      if (result == true) {
                                        await deleteData(data['id']);
                                      }
                                    },

                                    child: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.red,
                                      size: 22,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
    );
  }
}