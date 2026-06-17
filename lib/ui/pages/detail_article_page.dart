import 'package:flutter/material.dart';
import 'package:sipilah_app/models/article_model.dart';
import 'package:sipilah_app/services/notification_service.dart';
import 'package:vs_scrollbar/vs_scrollbar.dart';

class DetailArticlePage extends StatefulWidget {
  final ArticleModel article;

  const DetailArticlePage({super.key, required this.article});

  @override
  State<DetailArticlePage> createState() => _DetailArticlePageState();
}

class _DetailArticlePageState extends State<DetailArticlePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),

        //untuk arrow back
        iconTheme: const IconThemeData(color: Colors.white),

        // untuk title
        title: Text(
          widget.article.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Stack(
        children: [
          ListView(
            children: [
              // GAMBAR
              Image.asset(
                widget.article.image,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              const SizedBox(height: 16),

              // JUDUL
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        widget.article.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // DESKRIPSI
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  widget.article.description.trim(),
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.grey,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ISI ARTIKEL (FULL)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SelectableText(
                  widget.article.content.trim(),
                  textAlign: TextAlign.justify,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.8,
                    letterSpacing: 0.1,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),

          // LOVE BUTTON
          Positioned(
            right: 20,
            bottom: 25,
            child: GestureDetector(
              onTap: () async {
                setState(() {
                  widget.article.isLiked = !widget.article.isLiked;
                });
                if (widget.article.isLiked) {
                  await NotificationService.showNotification(
                    title: "Artikel Disukai ❤️",
                    body:
                        "Kamu menyukai artikel ${widget.article.title}",
                  );
                } else {
                  await NotificationService.showNotification(
                    title: "Like Dihapus 💔",
                    body:
                        "Kamu membatalkan like artikel",
                  );
                }
              },

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),

                width: 60,
                height: 60,

                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Icon(
                  widget.article.isLiked ? Icons.favorite : Icons.favorite_border,

                  color: widget.article.isLiked ? Colors.red : Colors.white,

                  size: 30,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
