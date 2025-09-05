import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/pages/user/detail_product.dart';

class ProductCard extends StatefulWidget {
  final String imageProduct;
  final String title;
  final String price;
  final String univ;
  final String description;
  final String docId;

  const ProductCard({
    super.key,
    required this.imageProduct,
    required this.price,
    required this.univ,
    required this.title,
    required this.description,
    required this.docId,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;

   double price = double.tryParse(widget.price) ?? 0.0;
    int finalprice = price.toInt();

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailProduct(
              image: widget.imageProduct,
              title: widget.title,
              price: widget.price,
              univ: widget.univ,
              deskripsi: widget.description,
              docId: widget.docId,
            ),
          ),
        );
      },
      child: Container(
        width: sizewidth * 180 / fullwidth,
        height: sizeheight * 245 / fullheight,
        margin: EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: grey, width: 1.5),
        ),
        child: Padding(
          padding: EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(10),
                //IMAGE PRODUCT
                child: Image.network(
                  widget.imageProduct,
                  fit: BoxFit.cover,
                  width: sizewidth * 160 / fullwidth,
                  height: sizeheight * 166 / fullheight,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.broken_image),
                ),
              ),
              SizedBox(height: 1),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      Text(
                        widget.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    

                    Text(
                      'Rp${finalprice}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: sizewidth * 80 / fullwidth,
                          height: sizeheight * 20 / fullheight,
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
                        Icon(Icons.favorite_border_rounded, color: studeal),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
