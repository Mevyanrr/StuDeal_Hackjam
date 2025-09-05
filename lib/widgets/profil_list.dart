import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';

class ProfilList extends StatelessWidget {
  final IconData leading;
  final String judul;
  // final IconData prefix;
  // final VoidCallback routesPrefix;

  const ProfilList({super.key,
  required this.leading,
  required this.judul,
  // required this.prefix,
  // required this.routesPrefix,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(leading, color: studeal,),
            SizedBox(width:5 ,),
            Text(judul, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),)
          ],
        ),
        Icon(Icons.navigate_next_rounded , color: studeal,)
      ],
    );
  }
}