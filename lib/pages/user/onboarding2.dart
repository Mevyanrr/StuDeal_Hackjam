import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/onboarding_custom.dart';
import 'package:studeal/pages/user/onboarding3.dart';

class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomOnboarding(
         nextPage: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Onboarding3()),
    );
  },
        backIcon: CircleAvatar(
            backgroundColor: softStudeal,
            child: Center(
              child: Icon(Icons.arrow_back_ios_new, color: studeal,))),
        
        lewati: 'Lewati',
        image: 'assets/images/onboarding2.png',
        txtfitur: 'Reward System',
        deskripsi:
            'Setiap transaksi atau kontribusi dalam daur ulang barang memberikan poin reward yang dapat ditukar menjadi voucher  di transaksi berikutnya',
        txtbutton: 'Selanjutnya',
        totalPage: 3,
        currentPage: 1,
      ),
    );
  }
}

