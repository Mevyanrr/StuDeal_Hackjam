import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/produk_saya_card.dart';
import 'package:studeal/pages/user/checkout.dart';

class KeranjangPage extends StatelessWidget {
  const KeranjangPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: studeal,
        centerTitle: true,
        toolbarHeight: kToolbarHeight,
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        title: const Text(
          'Keranjangku',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 11, left: 22, right: 21),
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection("carts")
              .where("isCheckout", isEqualTo: false)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const CircularProgressIndicator();

            final docs = snapshot.data!.docs;

            return ListView.builder(
              itemCount: docs.length,
              itemBuilder: (context, index) {
                final item = docs[index];
                return ProdukSayaCard(
                  image: item["imageUrl"],
                  namaProduk: item["title"],
                  price: item["price"].toString(),
                  sampah: Icons.delete_forever_rounded,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CheckoutPage(
                          image: item["imageUrl"],
                          price: item["price"].toString(),
                          title: item["title"],
                          docId: item.id,
                          productId: item["productId"]
                        ),
                      ),
                    );
                  },
                  docId: item.id,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
