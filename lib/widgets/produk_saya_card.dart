import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/pages/user/detail_product.dart';

class ProdukSayaCard extends StatefulWidget {
  final String image;
  final String namaProduk;
  final String price;
  final String? status;
  final IconData? sampah;
  final VoidCallback? onTap;
  final String? docId;
  final String? univ;
  final String? deskripsi;
  

  const ProdukSayaCard({
    super.key,
    required this.image,
    required this.namaProduk,
    required this.price,
    this.status,
    this.sampah,
    this.onTap,
    this.docId,
    this.univ,
    this.deskripsi,
  });

  @override
  State<ProdukSayaCard> createState() => _ProdukSayaCardState();
}

class _ProdukSayaCardState extends State<ProdukSayaCard> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;

    double price = double.tryParse(widget.price) ?? 0.0;
    int finalprice = price.toInt();

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      height: sizeheight * 118 / fullheight,
      width: sizewidth * 369 / fullwidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: grey, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailProduct(
                          image: widget.image,
                          title: widget.namaProduk,
                          price: widget.price,
                          univ: widget.univ!,
                          deskripsi: widget.deskripsi!,
                          docId: widget.docId!,
                        ),
                      ),
                    );
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      widget.image,
                      fit: BoxFit.cover,
                      width: sizewidth * 98 / fullwidth,
                      height: sizeheight * 100 / fullheight,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image),
                    ),
                  ),
                ),
                SizedBox(width: sizewidth * 12 / fullwidth),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: sizewidth * 90 / fullwidth,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.namaProduk,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: sizewidth * 14 / fullwidth,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(
                            child: Text(
                              'Rp${finalprice}',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: sizewidth * 14 / fullwidth,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (widget.sampah != null)
                      Row(
                        children: [
                          Icon(Icons.favorite_border_rounded, color: studeal),
                        ],
                      ),
                  ],
                ),
              ],
            ),

            Column(
              children: [
                if (widget.status != null)
                  Container(
                    width: sizewidth * 77 / fullwidth,
                    height: sizeheight * 33 / fullheight,
                    decoration: BoxDecoration(
                      color: softStudeal,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: studeal, width: 1),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      widget.status!,
                      style: TextStyle(
                        color: studeal,
                        fontWeight: FontWeight.w500,
                        fontSize: sizewidth * 16 / fullwidth,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                if (widget.sampah != null)
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          height: sizeheight * 32 / fullheight,
                          width: sizewidth * 32 / fullwidth,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: grey, width: 1),
                          ),
                          child: Center(
                            child: GestureDetector(
                              onTap: () async {
                                await FirebaseFirestore.instance
                                    .collection("carts")
                                    .doc(widget.docId)
                                    .delete();

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Produk dihapus dari keranjang",
                                    ),
                                  ),
                                );
                              },
                              child: Icon(widget.sampah, color: grey),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: widget.onTap,
                          child: Container(
                            width: sizewidth * 113 / fullwidth,
                            height: sizeheight * 27 / fullheight,
                            decoration: BoxDecoration(
                              color: studeal,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                'Beli',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
