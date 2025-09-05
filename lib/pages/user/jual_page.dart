import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/navbar.dart';
import 'package:studeal/widgets/produk_saya_card.dart';

class JualPage extends StatefulWidget {
  const JualPage({super.key});

  @override
  State<JualPage> createState() => _JualPageState();
}

class _JualPageState extends State<JualPage> {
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
      
      title: Text('Penjualan', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),),),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 23, right: 22, top: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daftar Produk Saya',
                  style: TextStyle(
                    color: studeal,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: sizeheight * 12 / fullheight),
                SizedBox(
                  height: 50,
                  width: sizewidth * 368 / fullwidth,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(color: grey, width: 1),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Cari Produk Saya',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        suffixIcon: GestureDetector(
                          child: const Icon(Icons.search),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: sizeheight * 18 / fullheight),
                Expanded(
                  child: StreamBuilder(
                    stream: FirebaseFirestore.instance
                        .collection("products")
                        .where(
                          "sellerId",
                          isEqualTo: FirebaseAuth.instance.currentUser?.uid,
                        )
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return const Center(
                          child: Text("Belum ada produk yang kamu upload"),
                        );
                      }

                      final products = snapshot.data!.docs;

                      return ListView.builder(
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final data =
                              products[index].data() as Map<String, dynamic>;

                          return ProdukSayaCard(
                            image: data['imageUrl'] ?? "",
                            namaProduk: data['title'] ?? "Tanpa Nama",
                            price: (data['price'] is int)
                                ? data['price'].toString()
                                : (data['price'] is double)
                                ? data['price'].toStringAsFixed(0)
                                : "0",
                            status: "Tersedia",
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 22,
            bottom: 25,
            child: Container(
              width: sizewidth * 119 / fullwidth,
              height: sizeheight * 50 / fullheight,
              decoration: BoxDecoration(
                color: studeal,
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center, 
              child: GestureDetector(
                onTap: () {
                 Navigator.pushNamed(context, '/menjualbarang');

                },
                child: Text(
                  '+ Jual',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavbar(selectedItem: 3),
    );
  }
}
