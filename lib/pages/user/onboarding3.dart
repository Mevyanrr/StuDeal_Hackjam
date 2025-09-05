import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/onboarding_custom.dart';
import 'package:studeal/pages/auth/login.dart';

class Onboarding3 extends StatelessWidget {
  const Onboarding3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomOnboarding(
         nextPage: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  },
       backIcon: CircleAvatar(
            backgroundColor: softStudeal,
            child: Center(
              child: Icon(Icons.arrow_back_ios_new, color: studeal,))),
        lewati: 'Lewati',
        image: 'assets/images/onboarding3.png',
        txtfitur: 'Smart Match & Marketplace',
        deskripsi:
            'Belanja lebih dekat & relevan. Lihat barang dari kampusmu duluan, aman dengan rating & review.',
        txtbutton: 'Mulai Sekarang',
        totalPage: 3,
        currentPage: 2,
      ),
    );
  }
}

