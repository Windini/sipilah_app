class ArticleModel {
  final String title;
  final String image;
  final String description;
  final String content;

  // 🔥 LIKE / UNLIKE
  bool isLiked;

  ArticleModel({
    required this.title,
    required this.image,
    required this.description,
    required this.content,

    // default awal belum di-like
    this.isLiked = false,
  });
}