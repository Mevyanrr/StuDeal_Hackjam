import 'package:flutter/material.dart';
import 'package:studeal/widgets/onboarding_custom.dart';
import 'package:studeal/pages/user/onboarding2.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomOnboarding(
        nextPage: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Onboarding2()),
    );
  },
        backIcon: null,
        lewati: 'Lewati',
        image: 'assets/images/onboarding1.png',
        txtfitur: 'Eco-Detect',
        deskripsi:
            'Scan barangmu dengan kamera HP. Langsung tahu apakah bisa didaur ulang & dukung gaya hidup hijau.',
        txtbutton: 'Selanjutnya',
        totalPage: 3,
        currentPage: 0,
      ),
    );
  }
}
