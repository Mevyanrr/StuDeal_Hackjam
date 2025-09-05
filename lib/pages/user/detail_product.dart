import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/pages/user/beranda.dart';
import 'package:studeal/pages/user/chat_page.dart';
import 'package:studeal/pages/user/checkout.dart';
import 'package:studeal/pages/user/keranjang_page.dart';
import 'package:studeal/services/firestore_service.dart';
import 'package:studeal/widgets/rating_star.dart';

// imageProduct: widget.imageProduct,
//       title: widget.title,
//       price: widget.price,
//       univ: widget.univ,
//     ),
class DetailProduct extends StatefulWidget {
  final String image;
  final String price;
  final String title;
  final String univ;
  final String deskripsi;
  final String docId; // id dari collection products

  const DetailProduct({
    super.key,
    required this.image,
    required this.price,
    required this.univ,
    required this.title,
    required this.deskripsi,
    required this.docId,
  });

  @override
  State<DetailProduct> createState() => _DetailProductState();
}

class _DetailProductState extends State<DetailProduct> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;

    double price = double.tryParse(widget.price) ?? 0.0;
    int finalprice = price.toInt();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: sizeheight * 505 / fullheight,
                  width: sizewidth * 412 / fullwidth,
                  child: ClipRRect(
                    child: Image.network(widget.image, fit: BoxFit.cover),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 54, left: 22),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Beranda()),
                      );
                    },
                    child: CircleAvatar(
                      backgroundColor: softStudeal,
                      child: Center(
                        child: Icon(Icons.arrow_back_ios_new, color: studeal),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: EdgeInsets.only(left: 22, right: 20, top: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/price.png',
                        width: 22,
                        height: 22,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Rp$finalprice',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.school_outlined, color: studeal, size: 22),
                      SizedBox(width: 5),
                      Container(
                        width: sizewidth * 60 / fullwidth,
                        height: sizeheight * 30 / fullheight,
                        decoration: BoxDecoration(
                          color: softStudeal,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: studeal, width: 0.5),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          widget.univ,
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
                  SizedBox(height: 14),
                  Text(
                    'Deskripsi',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    widget.deskripsi,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                  ),
                  SizedBox(height: 14),
                  Text(
                    'Penjual',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      CircleAvatar(
                                  radius: 22,
                                  backgroundImage: NetworkImage(
                                    'https://tse3.mm.bing.net/th/id/OIP.Fpr2dydnqLLNd-rlqdDnuwHaHa?pid=Api&P=0&h=180',
                                  ),
                                  backgroundColor: Colors.grey,
                                ),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Stefani Putri',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          RatingIcon(rating: 4.3, size: 14,),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 22, right: 20, bottom: 41, top: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChatPage()),
                );
              },
              child: Container(
                width: sizewidth * 54 / fullwidth,
                height: sizeheight * 50 / fullheight,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: studeal, width: 2),
                ),
                child: const Center(
                  child: Icon(Icons.chat_outlined, color: studeal, size: 33),
                ),
              ),
            ),

            GestureDetector(
              onTap: () async {
                final uid = FirebaseAuth.instance.currentUser!.uid;
                final result = await FirestoreService().addToCart(
                  userId: uid,
                  productId: widget.docId,
                  title: widget.title,
                  imageUrl: widget.image,
                  price: widget.price,
                );

                if (!mounted) return;
                if (result != null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(result)));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Produk berhasil ditambahkan ke keranjang"),
                    ),
                  );
                }
              },
              child: Container(
                width: sizewidth * 145 / fullwidth,
                height: sizeheight * 50 / fullheight,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: studeal, width: 2),
                ),
                child: Center(
                  child: Text(
                    '+ Keranjang',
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
              onTap: () async {
                {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CheckoutPage(
                        image: widget.image,
                        price: widget.price,
                        title: widget.title,
                        docId: widget.docId,
                        productId: widget.docId,
                      ),
                    ),
                  );
                }
              },

              child: Container(
                width: sizewidth * 145 / fullwidth,
                height: sizeheight * 50 / fullheight,
                decoration: BoxDecoration(
                  color: studeal,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    'Beli Sekarang',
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
