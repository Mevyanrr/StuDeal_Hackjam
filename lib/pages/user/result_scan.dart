import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/pages/user/jualBarang.dart';

class ResultPage extends StatefulWidget {
  final String imagePath;
  const ResultPage({Key? key, required this.imagePath}) : super(key: key);

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  String description = "Menganalisis gambar...";

  @override
  void initState() {
    super.initState();
    analyzeImage();
  }

  Future<void> analyzeImage() async {
    final gemini = Gemini.instance;

    try {
      final response = await gemini.textAndImage(
        text: '''
Kamu sebagai juri penentu untuk menentukan kualitas produk dan kelayakan produk dari sebuah gambar suatu barang bekas. barang bekas itu nantinya akan di jual lagi.
Deskripsikan gambar ini secara singkat dan jelas dengan format berikut:
1. Sebutkan nama produk dalam 1 kalimat to the point (contoh: "gelas plastik warna pink", "gelas keramik warna pink", "kemeja lengan panjang").
2. Jika ada kekurangan, sebutkan secara singkat (contoh: "ada retak di bagian bawah", "warna kemeja sedikit pudar").
3. Berikan 1–2 kalimat tentang kualitas (contoh: "barang bagus", "rusak di beberapa bagian", "rusak parah").
4. Berikan opini singkat tentang kelayakan/status produk untuk bisa dijual atau tidak (contoh: "layak dijual lagi dengan harga miring",  "tidak layak untuk dijual lagi")

Aturan:
- Jangan gunakan kalimat pembuka seperti "gambar ini adalah" atau "ini adalah".
- Gunakan bahasa sederhana.
- Maksimal 5 kalimat, cukup untuk ditampilkan dalam 7 baris.

Contoh output:
"gelas keramik
ada retak kecil di bagian pinggir  
masih layak dipakai dan dijual dengan harga murah"

''',
        images: [File(widget.imagePath).readAsBytesSync()],
      );

      String result = response?.output ?? "Tidak ada deskripsi ditemukan.";

      // Batasi menjadi maksimal 7 baris
      final lines = result.split('\n');
      if (lines.length > 7) {
        result = lines.sublist(0, 7).join('\n') + "\n...";
      }

      setState(() {
        description = result;
      });
    } catch (e) {
      setState(() {
        description = "Terjadi kesalahan saat menganalisis gambar: $e";
      });
    }
  }

  Future<void> checkRecycle() async {
    final gemini = Gemini.instance;

    try {
      final response = await gemini.textAndImage(
          text: '''
Kamu sebagai juri penentu untuk menentukan bahan produk dan kegunaan produk dari sebuah gambar suatu barang bekas. Hasilnya akan menentukan apakah produk dapat di daur ulang atau tidak.
Deskripsikan gambar ini secara singkat dan jelas dengan format berikut:
1. Analisis bahan produk dari gambar dan sebutkan(contoh: "bahan dasar dari plastik", "bahan dasar dari besi", "bahan dasar kain").
2. Pilah bahan dasar yang bisa dan cocok untuk di daur ulang dan berikan jawaban(contoh: jika bahan dasar kain maka "bahan kain bisa di daur ulang").
3. Jika bahan bisa di daur ulang maka berikan beberapa rekomendasi daur ulang (contoh: "gelas bahan plastik dapat dijadikan pot bunga kecil di dalam ruangan, dapat di daur ulang untuk tempat pensil di meja belajar").


Aturan:
- Tulis kalimat dengan rapi dan estetik.
- Gunakan bahasa sederhana.
- Maksimal 5 kalimat, cukup untuk ditampilkan dalam 7 baris.

Contoh output:
"gelas ber bahan keramik tidak bisa di daur ulang.
- reuse jadi pot bunga kecil di dalam ruangan"

''',
        images: [File(widget.imagePath).readAsBytesSync()],
      );

      String result = response?.output ?? "Tidak bisa dianalisis.";

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Rekomendasi Daur Ulang",
                style: TextStyle(
                  color: studeal,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 12),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(Icons.close, color: studeal),
              ),
            ],
          ),

          contentPadding: EdgeInsets.zero,
          content: SizedBox(
            height: 378,
            width: 368,
            child: Stack(
              clipBehavior: Clip.none, 
              children: [
                ClipPath(
                  clipper: TopCurveClipper(),
                  child: Container(color: studeal.withOpacity(0.2)),
                ),

                
                Positioned(
                  top: 14,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Image.asset(
                      'assets/images/daurulang.png',
                      height: 120,
                    ),
                  ),
                ),

                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(
                    bottom: 15,
                      left: 10,
                      right: 10,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          result,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } catch (e) {
      // retry sekali kalau error 503
      if (e.toString().contains("503")) {
        Future.delayed(Duration(seconds: 3), () => checkRecycle());
      } else {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text("Rekomendasi Daur Ulang"),
            content: Text("Terjadi kesalahan: $e"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Tutup"),
              ),
            ],
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: studeal,
        centerTitle: true,
        toolbarHeight: kToolbarHeight,
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        title: Text(
          'Eco-Detect',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Stack(
        children: [
          // background gambar
          Image.file(
            File(widget.imagePath),
            width: size.width,
            height: sizeheight * 450 / fullheight,
            fit: BoxFit.cover,
          ),

          // container deskripsi nempel di bawah
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              height: sizeheight * 280 / fullheight, // tinggi card
              decoration: const BoxDecoration(
                color: Colors
                    .white, // kalau mau transparan -> pakai Colors.white.withOpacity(0.8)
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Deskripsi Produk :",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: EdgeInsets.only(left: 22, right: 22, bottom: 40),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                checkRecycle(); // fungsi popup dinamis
              },
              child: Container(
                width: sizewidth * 160 / fullwidth,
                height: sizeheight * 50 / fullheight,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: studeal, width: 2),
                ),
                child: Center(
                  child: Text(
                    'Daur Ulang',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: studeal,
                    ),
                  ),
                ),
              ),
            ),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => JualBarang(
                      imageFile: File(widget.imagePath), // ✅ kirim file gambar
                      description: description, // ✅ kirim deskripsi dari AI
                    ),
                  ),
                );
              },
              child: Container(
                width: sizewidth * 160 / fullwidth,
                height: sizeheight * 50 / fullheight,
                decoration: BoxDecoration(
                  color: studeal,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'Jual Barang',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, 150); // mulai sedikit ke bawah
    path.quadraticBezierTo(
      size.width / 2,
      15, // titik puncak di atas
      size.width,
      150, // lengkungan ke kanan
    );
    path.lineTo(size.width, size.height); // turun ke bawah kanan
    path.lineTo(0, size.height); // ke kiri bawah
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
