import 'dart:io';
import 'package:flutter/material.dart';
import 'package:sipilah_app/models/riwayat_model.dart';

class RiwayatCard extends StatelessWidget {
  final RiwayatModel data;

  const RiwayatCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        boxShadow: [
          BoxShadow(blurRadius: 6, color: Colors.black.withOpacity(0.1)),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // IMAGE
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),

                child: Image.file(
                  File(data.image),

                  height: 120,

                  width: double.infinity,

                  fit: BoxFit.cover,

                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 120,

                      color: Colors.grey[300],

                      child: const Center(child: Icon(Icons.broken_image)),
                    );
                  },
                ),
              ),

              // CONFIDENCE
              Positioned(
                top: 8,
                right: 8,

                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Text(
                    "${data.confidence.toStringAsFixed(2)}%",

                    style: const TextStyle(
                      fontSize: 10,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // TEXT
          Padding(
            padding: const EdgeInsets.all(10),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  data.nama,

                  maxLines: 1,

                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontWeight: FontWeight.bold,

                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  data.tanggal,

                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}