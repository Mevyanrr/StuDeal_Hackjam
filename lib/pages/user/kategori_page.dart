import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/product_card.dart';
import 'package:studeal/models/products_model.dart';
import 'package:studeal/models/user_model.dart';
import 'package:studeal/services/firestore_service.dart';

class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;

    final currentUid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
      toolbarHeight: sizeheight*105/fullheight,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, color: studeal),
        ),
        title: SizedBox(
          height: 50,
          width: sizewidth * 368 / fullwidth,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari Kebutuhanmu',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: GestureDetector(child: const Icon(Icons.search)),
              ),
            ),
          ),
        ),
      ),
      body: Expanded(
        child: FutureBuilder<UserModel>(
          future: FirestoreService().getUserById(currentUid),
          builder: (context, userSnapshot) {
            if (userSnapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!userSnapshot.hasData) {
              return const Center(child: Text("User tidak ditemukan"));
            }

            return Padding(
              padding: const EdgeInsets.only(left: 23, right: 8, top: 10),
              child: StreamBuilder<List<ProductModel>>(
                stream: FirestoreService().getProducts(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Text("Belum ada produk tersedia"),
                    );
                  }

                  final products = snapshot.data!;

                  double screenWidth = MediaQuery.of(context).size.width;
                  double cardWidth = screenWidth * 180 / 412;
                  double cardHeight =
                      MediaQuery.of(context).size.height * 262 / 917;
                  double aspectRatio = cardWidth / cardHeight;

                  return GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: aspectRatio,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];

                      return ProductCard(
                        imageProduct: product.imageUrl,
                        price: product.price.toString(),
                        univ: getUniversityShortName(
                          product.universitas ?? "",
                        ), 
                        title: product.title,
                        description: product.description,
                        docId: product.id,
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

String getUniversityShortName(String universitas) {
  switch (universitas) {
    case "Universitas Brawijaya":
      return "UB";
    case "Universitas Negeri Malang":
      return "UM";
    case "Politeknik Negeri Malang":
      return "Polinema";
    case "Binus University":
      return "Binus";
    default:
      return universitas; //fallback kalo gak ketemu
  }
}
