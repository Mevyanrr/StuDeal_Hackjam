import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/navbar.dart';
import 'package:studeal/widgets/profil_list.dart';
import 'package:studeal/widgets/rating_star.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;

    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: sizeheight * 189 / fullheight,
              width: sizewidth,
              decoration: const BoxDecoration(
                color: studeal,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              padding: EdgeInsets.only(
                left: sizewidth * 25 / fullwidth,
                top: sizeheight * 81 / fullheight,
              ),
              child: const Text(
                'Profil',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: sizeheight * 150 / fullheight),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: sizewidth * 23 / fullwidth,
                      ),
                      height: sizeheight * 110 / fullheight,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const CircleAvatar(
                                  radius: 40,
                                  backgroundImage: NetworkImage(
                                    'https://tse3.mm.bing.net/th/id/OIP.Fpr2dydnqLLNd-rlqdDnuwHaHa?pid=Api&P=0&h=180',
                                  ),
                                  backgroundColor: Colors.grey,
                                ),
                                SizedBox(width: 5),
                                Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Valisha Dinda',
                                      style: TextStyle(color: Colors.black),
                                    ),
                                    RatingIcon(rating: 4.3, size: 16,),
                                    Container(
                                      width: sizewidth * 60 / fullwidth,
                                      height: sizeheight * 16 / fullheight,
                                      decoration: BoxDecoration(
                                        color: softStudeal,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: studeal,
                                          width: 0.5,
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: const Text(
                                        "UB",
                                        style: TextStyle(
                                          color: studeal,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Container(
                              width: sizewidth * 100 / fullwidth,
                              height: sizeheight * 30 / fullheight,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: studeal, width: 1.5),
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                'Edit Profil',
                                style: TextStyle(
                                  color: studeal,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: sizeheight * 25 / fullheight),

                    Container(
                      height: sizeheight * 210 / fullheight,
                      width: sizewidth * 368 / fullwidth,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: const [
                            Text(
                              'Riwayat',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                            ProfilList(
                              leading: Icons.shopping_cart_checkout_rounded,
                              judul: 'Pembelian',
                            ),
                            Divider(),
                            ProfilList(
                              leading: Icons.discount_rounded,
                              judul: 'Penjualan',
                            ),
                            Divider(),
                            ProfilList(
                              leading: Icons.document_scanner_outlined,
                              judul: 'Scan',
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: sizeheight * 20 / fullheight),

                    Container(
                      height: sizeheight * 170 / fullheight,
                      width: sizewidth * 368 / fullwidth,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: const [
                            Text(
                              'Akun',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                            ProfilList(
                              leading: Icons.star,
                              judul: 'Rating dan Review',
                            ),
                            Divider(),
                            ProfilList(
                              leading: Icons.favorite,
                              judul: 'Wishlist',
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: sizeheight * 37 / fullheight),

                    GestureDetector(
                      child: Container(
                        width: sizewidth * 368 / fullwidth,
                        height: sizeheight * 50 / fullheight,
                        decoration: BoxDecoration(
                          color: studeal,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'Keluar',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavbar(selectedItem: 4),
    );
  }
}
