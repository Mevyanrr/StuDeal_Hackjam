import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/navbar.dart';
import 'package:studeal/widgets/product_card.dart';
import 'package:studeal/models/products_model.dart';
import 'package:studeal/models/user_model.dart';
import 'package:studeal/pages/user/kategori_page.dart';
import 'package:studeal/pages/user/keranjang_page.dart';
import 'package:studeal/pages/user/point_page.dart';
import 'package:studeal/services/firestore_service.dart';

class Beranda extends StatelessWidget {
  const Beranda({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;

    final currentUid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: sizeheight * 262 / fullheight,
                width: sizewidth * 412 / fullwidth,
                decoration: BoxDecoration(
                  color: studeal,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    left: sizewidth * 23 / fullwidth,
                    right: sizewidth * 23 / fullwidth,
                    top: sizeheight * 65 / fullheight,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Halo, Valisha 👋🏻 ',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => KeranjangPage(),
                                ),
                              );
                            },
                            child: Icon(
                              Icons.shopping_cart_outlined,
                              size: 30,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'Lagi nyari barang apa hari ini?',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: sizeheight*17/fullheight),
                      SizedBox(
                        height:sizeheight* 50/fullheight,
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
                              suffixIcon: GestureDetector(
                                onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => KategoriPage(),
                                ),
                              );
                            },
                                child: const Icon(Icons.search),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                bottom: -17,
                left: sizewidth * 23 / fullwidth,
                child: SizedBox(
                  height:sizeheight* 45/fullheight,
                  width: sizewidth * 367 / fullwidth,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: grey, width: 1.5),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset('assets/images/coin.png'),
                          SizedBox(width: sizewidth*2/fullwidth),
                          Text(
                            '10 Poin',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: sizewidth*48/fullwidth),
                          Text('Kumpulkan poin StuDeal'),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PointPage(),
                                ),
                              );
                            },
                            child: Icon(Icons.arrow_forward_ios),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: EdgeInsets.only(left: 23, top: 35, bottom: 0),
            child: Text(
              'Rekomendasi Untukmu',
              style: TextStyle(
                color: studeal,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

         //List product card nya
          Expanded(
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
                     stream: FirestoreService().getAvailableProducts(),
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
        ],
      ),
      bottomNavigationBar: BottomNavbar(selectedItem: 0),
    );
  }
}

String getUniversityShortName(String universitas) {
  switch (universitas) {
    case "Universitas Brawijaya":
      return "UB";
    case "Universitas Negeri Malang":
      return "UM";
    case 'Universitas Muhammadiyah Malang':
      return "UMM";
    case "Binus University":
      return "Binus";
      case 'Universitas Ma Chung':
      return "Machung";
      case 'UIN Malang':
      return "Uin";
    default:
      return universitas; 
  }
}
