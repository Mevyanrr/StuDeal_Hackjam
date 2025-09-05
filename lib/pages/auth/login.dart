import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studeal/widgets/backg_auth.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/textfield_custom.dart';
import 'package:studeal/pages/user/beranda.dart';
import 'package:studeal/providers/textfield_provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> loginUser() async {
    try {
      //cek input kosong ato ga
      if (emailController.text.isEmpty || passwordController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Email dan password tidak boleh kosong'),
          ),
        );
        return;
      }

      //proses login
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      //pindah ke beranda kalo sukses
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Beranda()),
      );
    } on FirebaseAuthException catch (e) {
      String message = '';
      if (e.code == 'user-not-found') {
        message = 'Email belum terdaftar';
      } else if (e.code == 'wrong-password') {
        message = 'Password salah';
      } else {
        message = 'Terjadi kesalahan: email dan password tidak sesuai';
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;
    return ChangeNotifierProvider(
      create: (_) => TextFieldProvider(),
      child: Consumer<TextFieldProvider>(
        builder: (context, provider, _) {
          return Scaffold(
            body: Stack(
              children: [
                BackgroundAuth(
                  text1: 'Selamat Datang di StuDeal 👋🏻',
                  text2: 'Temukan & Jual Barang Kos dengan Mudah',
                ),
                SingleChildScrollView(
                  child: Container(
                    margin: EdgeInsets.only(
                      top: sizeheight * 245 / fullheight,
                      left: sizewidth * 22 / fullwidth,
                    ),
                    height: sizeheight * 560 / fullheight,
                    width: sizewidth * 370 / fullwidth,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Color(0xFFCFCFCF), width: 1),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: sizewidth * 16 / fullwidth,
                        top: sizeheight * 20 / fullheight,
                        right: sizewidth * 16 / fullwidth,
                        bottom: sizeheight * 22 / fullheight,
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Masuk',
                            style: TextStyle(
                              color: studeal,
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: sizeheight * 15 / fullheight),
                          CustomTextField(
                            controller: emailController,
                            text: 'Email',
                            prefIcon: Icons.email,
                            hintText: 'Masukkan emailmu',
                            suffixIcon: null,
                            maxLines: 1,
                          ),
                          CustomTextField(
                            controller: passwordController,
                            text: 'Password',
                            prefIcon: Icons.lock,
                            hintText: '*****',
                            suffixIcon: Icons.visibility_off,
                            isPassword: true,
                            maxLines: 1,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                'Lupa Password?',
                                style: TextStyle(
                                  color: grey,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: sizeheight * 15 / fullheight),
                          GestureDetector(
                            onTap: () async {
                              await loginUser();
                            },
                            child: Container(
                              width: sizewidth * 338 / fullwidth,
                              height: sizeheight * 50 / fullheight,
                              decoration: BoxDecoration(
                                color: studeal,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  'Masuk',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: sizeheight * 20 / fullheight),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Image.asset(
                                'assets/images/Line.png',
                                width: sizewidth * 134 / fullwidth,
                                color: grey,
                              ),
                              SizedBox(width: sizewidth * 12 / fullwidth),
                              Text(
                                'atau',
                                style: TextStyle(
                                  color: grey,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(width: sizewidth * 12 / fullwidth),
                              Image.asset(
                                'assets/images/Line.png',
                                width: sizewidth * 134 / fullwidth,
                                color: grey,
                              ),
                            ],
                          ),
                          SizedBox(height: sizeheight * 20 / fullheight),
                          Container(
                            width: sizewidth * 338 / fullwidth,
                            height: sizeheight * 50 / fullheight,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: studeal, width: 1.5),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset('assets/images/google.png'),
                                SizedBox(width: sizewidth * 8 / fullwidth),
                                Text(
                                  'Masuk dengan Google',
                                  style: TextStyle(
                                    color: studeal,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: sizeheight * 16 / fullheight),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Belum punya akun? ",
                                style: TextStyle(color: grey, fontSize: 14),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/signup',
                                  );
                                },
                                child: Text(
                                  "Daftar",
                                  style: TextStyle(
                                    color: studeal,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
