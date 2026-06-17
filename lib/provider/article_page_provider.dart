import 'package:flutter/material.dart';
import 'package:sipilah_app/models/article_model.dart';

class ArticlePageProvider with ChangeNotifier {
  List<ArticleModel> artikelList = [];

  Future<void> ambilArtikel() async {
    await Future.delayed(const Duration(milliseconds: 500));

    artikelList = [
      ArticleModel(
        title: "Jenis-jenis Sampah dan Cara Mengelolanya",
        image: "assets/artikel/jenis_jenis_sampah.png",
        description:
            "Memilah sampah bukan sekadar kebiasaan, tetapi langkah penting untuk menjaga lingkungan, mempermudah daur ulang, dan mengurangi dampak pencemaran.",
        content:
            '''
      Sampah adalah sisa kegiatan manusia atau proses alam yang sudah tidak digunakan lagi. Jika tidak dikelola dengan baik, sampah dapat menimbulkan berbagai masalah seperti pencemaran lingkungan, banjir, hingga gangguan kesehatan.

      Agar pengelolaan sampah lebih efektif, penting bagi kita untuk memahami jenis-jenis sampah dan cara menanganinya.

      🔍 Jenis-Jenis Sampah

      1. Sampah Organik  
      Sampah organik adalah sampah yang berasal dari makhluk hidup dan mudah terurai secara alami.

      Contoh:
      • Sisa makanan
      • Kulit buah dan sayur
      • Daun kering

      Cara mengelola:
      • Dijadikan kompos atau pupuk alami
      • Dibuang di tempat khusus sampah organik
      • Diolah menjadi pakan ternak

      2. Sampah Anorganik  
      Sampah anorganik adalah sampah yang sulit terurai dan biasanya berasal dari bahan buatan manusia.

      Contoh:
      • Plastik
      • Botol kaca
      • Kaleng
      • Kertas

      Cara mengelola:
      • Dipilah berdasarkan jenisnya
      • Didaur ulang menjadi produk baru
      • Dijual ke bank sampah

      3. Sampah B3 (Bahan Berbahaya dan Beracun)  
      Sampah B3 adalah sampah yang mengandung zat berbahaya dan dapat membahayakan kesehatan manusia serta lingkungan.

      Contoh:
      • Baterai bekas
      • Lampu neon
      • Obat-obatan
      • Limbah kimia

      Cara mengelola:
      • Tidak dibuang sembarangan
      • Disimpan terpisah dari sampah lain
      • Dibuang ke tempat khusus limbah B3

      🌱 Pentingnya Memahami Jenis Sampah

      Dengan mengetahui jenis-jenis sampah, kita dapat:
      • Mempermudah proses daur ulang
      • Mengurangi jumlah sampah di Tempat Pembuangan Akhir (TPA)
      • Menjaga lingkungan tetap bersih dan sehat
      • Mencegah pencemaran tanah, air, dan udara

      ⚠️ Dampak Jika Sampah Tidak Dikelola dengan Baik

      • Menyebabkan pencemaran lingkungan
      • Menimbulkan bau tidak sedap
      • Menjadi sarang penyakit
      • Menyumbat saluran air dan menyebabkan banjir

      💡 Tips Memilah Sampah di Rumah

      • Sediakan minimal 3 tempat sampah (organik, anorganik, B3)
      • Biasakan membersihkan sampah sebelum dibuang
      • Pisahkan sampah berdasarkan jenisnya setiap hari
      • Edukasi anggota keluarga untuk ikut memilah sampah

      📌 Contoh Penerapan Sehari-hari

      Saat selesai makan:
      • Sisa makanan → tempat sampah organik
      • Botol minum plastik → tempat sampah anorganik
      • Baterai bekas → simpan di wadah khusus B3

      Dengan kebiasaan kecil ini, kita sudah ikut menjaga lingkungan.

      📌 Kesimpulan

      Memahami jenis-jenis sampah adalah langkah awal untuk menciptakan lingkungan yang bersih dan sehat. Dengan memilah dan mengelola sampah dengan benar, kita dapat mengurangi dampak negatif terhadap lingkungan dan bahkan memberikan manfaat ekonomi.

      Yuk mulai dari sekarang, karena perubahan besar dimulai dari langkah kecil! 🌍''',
      ),

      ArticleModel(
        title: "Cara Mengurangi Sampah Plastik di Rumah Tangga",
        image: "assets/artikel/sampah_plastik_rumah_tangga.jpg",
        description:
            "Langkah sederhana yang bisa dilakukan di rumah untuk mengurangi penggunaan plastik dan menjaga lingkungan tetap bersih dan sehat.",
        content:
            '''
      Sampah plastik adalah salah satu masalah terbesar di lingkungan saat ini. Tanpa disadari, aktivitas sehari-hari di rumah seperti belanja, makan, atau minum justru menghasilkan banyak sampah plastik.

      Kabar baiknya, kita bisa mulai menguranginya dari kebiasaan kecil yang sederhana.

      🔍 Kenapa Sampah Plastik Perlu Dikurangi?

      Plastik sangat sulit terurai, bahkan bisa membutuhkan waktu ratusan tahun. Jika tidak dikelola dengan baik, plastik dapat mencemari tanah, air, dan laut, serta membahayakan makhluk hidup.

      🏠 Kebiasaan Sehari-hari yang Menyebabkan Sampah Plastik

      • Membeli air minum kemasan setiap hari
      • Menggunakan kantong plastik saat belanja
      • Memesan makanan dengan banyak kemasan plastik
      • Menggunakan sedotan sekali pakai

      💡 Cara Mengurangi Sampah Plastik (Praktis & Realistis)

      1. Gunakan Botol Minum Sendiri  
      Daripada beli air kemasan, biasakan membawa botol minum sendiri dari rumah.

      2. Bawa Tas Belanja Kain  
      Saat belanja, gunakan tas kain agar tidak perlu kantong plastik.

      3. Kurangi Pesan Makanan Online  
      Jika memungkinkan, masak sendiri atau pilih tempat makan yang minim kemasan plastik.

      4. Hindari Sedotan Plastik  
      Gunakan sedotan stainless atau tidak pakai sedotan sama sekali.

      5. Pilih Produk Isi Ulang (Refill)  
      Gunakan produk seperti sabun atau deterjen isi ulang untuk mengurangi kemasan plastik.

      6. Gunakan Wadah Sendiri  
      Saat membeli makanan, gunakan wadah dari rumah.

      📌 Contoh Penerapan Sehari-hari

      • Mau ke kampus → bawa botol minum sendiri  
      • Belanja minimarket → bawa tote bag  
      • Beli makan → minta tanpa plastik tambahan  

      Kebiasaan kecil ini kalau dilakukan setiap hari bisa mengurangi banyak sampah plastik.

      ⚠️ Dampak Jika Tidak Dikurangi

      • Lingkungan menjadi kotor dan tercemar
      • Plastik menumpuk di laut dan membahayakan hewan
      • Mikroplastik bisa masuk ke tubuh manusia

      📌 Kesimpulan

      Mengurangi sampah plastik tidak harus sulit. Dengan kebiasaan sederhana dan konsisten, kita bisa memberikan dampak besar bagi lingkungan.

      Mulai dari diri sendiri, mulai dari rumah, dan mulai dari sekarang! 🌱''',
      ),

      ArticleModel(
        title: "Kenapa Sampah Harus Dipilih? Ini Pentingnya untuk Lingkungan",
        image: "assets/artikel/memilah_sampah.jpg",
        description:
            "Memilah sampah bukan sekadar kebiasaan, tetapi langkah penting untuk menjaga lingkungan, mempermudah daur ulang, dan mengurangi dampak pencemaran.",
        content:
            '''
      Memilah sampah adalah langkah sederhana yang sering dianggap sepele, padahal memiliki dampak besar bagi lingkungan dan kehidupan sehari-hari.

      🔍 Apa itu memilah sampah?
      Memilah sampah adalah kegiatan memisahkan sampah berdasarkan jenisnya, seperti sampah organik, anorganik, dan bahan berbahaya.

      🌱 Manfaat memilah sampah:
      1. Mempermudah proses daur ulang  
      Sampah yang sudah dipilah akan lebih mudah diproses kembali menjadi barang baru.

      2. Mengurangi pencemaran lingkungan  
      Sampah yang tercampur dapat mencemari tanah, air, dan udara.

      3. Mengurangi volume sampah di TPA  
      Tempat Pembuangan Akhir (TPA) bisa cepat penuh jika semua sampah dicampur.

      4. Menjaga kesehatan  
      Sampah yang tidak dikelola dengan baik dapat menjadi sumber penyakit.

      ⚠️ Dampak jika tidak memilah sampah:
      • Lingkungan menjadi kotor dan tercemar
      • Sampah menumpuk dan sulit diolah
      • Meningkatkan risiko banjir akibat saluran tersumbat

      💡 Tips memulai dari rumah:
      • Sediakan minimal 2 tempat sampah (organik & anorganik)
      • Biasakan membuang sampah sesuai jenisnya
      • Edukasi anggota keluarga

      📌 Kesimpulan:
      Memilah sampah adalah langkah kecil yang memberikan dampak besar. Dengan kebiasaan ini, kita bisa membantu menjaga lingkungan tetap bersih dan sehat.

      Yuk mulai dari sekarang! 🌍''',
      ),

      ArticleModel(
        title: "Cara Menjual Sampah ke Bank Sampah",
        image: "assets/artikel/menjual_sampah.jpg",
        description:
            "Pelajari langkah mudah mengumpulkan dan menjual sampah agar memiliki nilai ekonomi.",
        content:
            '''
      Bank sampah adalah tempat di mana sampah yang sudah dipilah bisa ditabung dan ditukar menjadi uang. Ini adalah cara mudah untuk menghasilkan uang sekaligus menjaga lingkungan.

      🔍 Apa itu Bank Sampah?

      Bank sampah bekerja seperti bank pada umumnya, tetapi yang ditabung adalah sampah yang sudah dipilah, seperti plastik, kertas, dan logam.

      💰 Keuntungan Menjual Sampah

      • Mendapatkan penghasilan tambahan
      • Lingkungan jadi lebih bersih
      • Sampah tidak terbuang sia-sia

      🪜 Langkah-Langkah Menjual Sampah

      1. Pilah Sampah dari Rumah  
      Pisahkan sampah seperti plastik, kertas, dan kaleng.

      2. Bersihkan Sampah  
      Cuci sampah dari sisa makanan agar tidak bau dan lebih bernilai.

      3. Keringkan Sampah  
      Pastikan sampah dalam kondisi kering sebelum disimpan.

      4. Kumpulkan dalam Jumlah Tertentu  
      Semakin banyak sampah, semakin besar nilai yang didapat.

      5. Cari Bank Sampah Terdekat  
      Datangi bank sampah di sekitar rumah atau kampus.

      6. Setorkan Sampah  
      Petugas akan menimbang dan mencatat nilai sampah kamu.

      7. Ambil atau Tabung Uangnya  
      Hasilnya bisa langsung diambil atau ditabung.

      💡 Tips Biar Lebih Untung

      • Fokus kumpulkan plastik botol dan kardus
      • Rutin setor (misalnya seminggu sekali)
      • Ajak keluarga atau teman ikut mengumpulkan

      📌 Contoh Nyata

      Dalam 1 minggu:
      • 10 botol plastik + kardus → bisa jadi uang tambahan
      • Kalau rutin, bisa jadi pemasukan bulanan

      📌 Kesimpulan

      Menjual sampah ke bank sampah adalah cara mudah untuk mengubah sampah menjadi sesuatu yang bernilai. Selain mendapatkan uang, kamu juga ikut menjaga lingkungan.

      Yuk mulai dari sekarang, jangan buang sampah sembarangan! ♻️''',
      ),

      ArticleModel(
        title: "Bahaya Mikroplastik bagi Kesehatan dan Lingkungan",
        image: "assets/artikel/bahaya_mikroplastik.jpg",
        description:
            "Kenali dampak mikroplastik yang dapat masuk ke tubuh manusia dan merusak ekosistem.",
        content:
            '''
      Tanpa kita sadari, setiap hari kita bisa mengonsumsi mikroplastik.

      🔍 Apa itu Mikroplastik?

      Mikroplastik adalah partikel plastik sangat kecil (kurang dari 5 mm) yang berasal dari plastik yang hancur atau produk tertentu.

      ⚠️ Fakta Mengejutkan

      Penelitian menunjukkan bahwa manusia bisa mengonsumsi mikroplastik setara dengan satu kartu ATM setiap minggu.

      Mikroplastik bisa masuk ke tubuh melalui:
      • Air minum
      • Makanan laut
      • Udara yang kita hirup

      💀 Dampak bagi Kesehatan

      • Masuk ke dalam organ tubuh
      • Berpotensi mengganggu sistem hormon
      • Menyebabkan peradangan dalam tubuh

      🌊 Dampak bagi Lingkungan

      • Mencemari laut dan sungai
      • Dimakan oleh ikan dan hewan laut
      • Masuk ke rantai makanan manusia

      🔁 Dari Sampah ke Tubuh Kita

      Plastik yang dibuang sembarangan akan:
      → Hancur menjadi mikroplastik  
      → Masuk ke laut  
      → Dimakan ikan  
      → Ikan dikonsumsi manusia  

      Siklus ini terus berulang tanpa kita sadari.

      💡 Cara Mengurangi Mikroplastik

      • Kurangi penggunaan plastik sekali pakai
      • Gunakan botol minum sendiri
      • Hindari produk dengan microbeads
      • Pilih produk ramah lingkungan

      📌 Kesimpulan

      Mikroplastik adalah ancaman nyata yang tidak terlihat. Dampaknya tidak langsung, tetapi sangat berbahaya dalam jangka panjang.

      Mulai kurangi plastik dari sekarang, karena apa yang kita buang hari ini bisa kembali ke tubuh kita di masa depan. 🌍''',
      ),

      ArticleModel(
        title: "Cara Mengelola Sampah Organik Menjadi Kompos",
        image: "assets/artikel/sampah_organik_menjadi_kompos.jpg",
        description:
            "Panduan sederhana mengolah sampah dapur menjadi pupuk kompos yang bermanfaat untuk tanaman.",
        content: '''
        Sampah organik seperti sisa makanan, kulit buah, dan daun kering dapat diolah menjadi kompos yang berguna sebagai pupuk alami. Dengan membuat kompos, kita dapat mengurangi jumlah sampah sekaligus menyuburkan tanah.

        🧰 Alat dan Bahan:
        • Ember atau tong kompos
        • Tanah
        • Sampah organik (sayur, buah, daun)
        • Air secukupnya

        🪜 Langkah-langkah:
        1. Masukkan sampah organik ke dalam wadah
        2. Tambahkan tanah di atasnya
        3. Siram sedikit air agar lembap
        4. Aduk setiap beberapa hari
        5. Tunggu 2–4 minggu hingga berubah menjadi kompos

        🌱 Manfaat Kompos:
        • Menyuburkan tanaman
        • Mengurangi sampah rumah tangga
        • Ramah lingkungan

        📌 Kesimpulan:
        Mengolah sampah organik menjadi kompos adalah cara mudah dan bermanfaat untuk menjaga lingkungan sekaligus menghasilkan pupuk alami.
        ''',
      ),
    ];

    notifyListeners();
  }

  List<ArticleModel> get articles => artikelList;

  bool get isLoading => artikelList.isEmpty;

  // Like / Unlike Artikel
  void toggleLike(int index) {
    artikelList[index].isLiked = 
        !artikelList[index].isLiked; // Toggle status like
    notifyListeners(); // Update UI
  }
}
