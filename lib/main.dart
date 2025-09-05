import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:studeal/pages/auth/login.dart';
import 'package:studeal/pages/auth/signup.dart';
import 'package:studeal/pages/user/beranda.dart';
import 'package:studeal/pages/user/chat_page.dart';
import 'package:studeal/pages/user/detail_product.dart';
import 'package:studeal/pages/user/eco_detect_page.dart';
import 'package:studeal/pages/user/jualBarang.dart';
import 'package:studeal/pages/user/jual_page.dart';
import 'package:studeal/pages/user/keranjang_page.dart';
import 'package:studeal/pages/user/onboarding1.dart';
import 'package:studeal/pages/user/onboarding2.dart';
import 'package:studeal/pages/user/onboarding3.dart';
import 'package:studeal/pages/user/point_page.dart';
import 'package:studeal/pages/user/profil.dart';
import 'package:studeal/pages/user/splash.dart';
import 'package:studeal/services/firebase_options.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await Supabase.initialize(
    url: 'https://sjgzmwuwwxaxnoccexqv.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InNqZ3ptd3V3d3hheG5vY2NleHF2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTY1NDExMjksImV4cCI6MjA3MjExNzEyOX0.6CBmkivUGM4tUvy-Q8lIoBkqDjqO-OUBb1tTtRDJzFc'
  );

  Gemini.init(apiKey: 'AIzaSyCJUb5ymq3CZegUmZ1KUOvmySRj9LLFNHQ');

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // theme: ThemeData(
      //   fontFamily: 'PlusJakartaSans',
      // ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',

      
      routes: {
        '/splash': (context) => const SplashPage(),
        '/onboard1': (context) => const Onboarding1(),
        '/onboard2': (context) => const Onboarding2(),
        '/onboard3': (context) => const Onboarding3(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignUpPage(),
        '/beranda': (context) => const Beranda(),
        '/jual': (context) => const JualPage(),
        '/menjualbarang': (context) => const JualBarang(),
        '/eco-detect': (context) => const CameraPage(),
        '/chat': (context) => const ChatPage(),
        '/keranjang':(context) => const KeranjangPage(),
        '/pointku':(context) => const PointPage(),
        '/detailproduk': (context) => DetailProduct(
          image: '',
          title: '',
          price: '',
          univ: '',
          deskripsi: '',
          docId: '',
        ),
        '/profil':(context) => const ProfilPage()
        
        
      },
    );
  }
}

