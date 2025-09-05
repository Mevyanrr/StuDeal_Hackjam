import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studeal/widgets/backg_auth.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/dropdown_textfield.dart';
import 'package:studeal/widgets/textfield_custom.dart';
import 'package:studeal/models/user_model.dart';
import 'package:studeal/pages/auth/login.dart';
import 'package:studeal/providers/textfield_provider.dart';
import 'package:studeal/services/auth_service.dart';
import 'package:studeal/services/firestore_service.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  String message = "";
  String? selectedUniversity;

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
                  text1: 'Buat Akun StuDeal🌟',
                  text2: 'Mulai Hemat & Cuan dari Barang Kos',
                ),
                SingleChildScrollView(
                  child: Container(
                    margin: EdgeInsets.only(
                      top: sizeheight * 245 / fullheight,
                      left: sizewidth * 22 / fullwidth,
                    ),
                    height: sizeheight * 625 / fullheight,
                    width: sizewidth * 370 / fullwidth,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Color(0xFFCFCFCF), width: 1),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                        left:sizewidth* 16/fullwidth,
                        top:sizeheight* 20/fullheight,
                        right: sizewidth* 16/fullwidth,
                        bottom: sizeheight* 22/fullheight,
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Daftar',
                            style: TextStyle(
                              color: studeal,
                              fontSize: sizewidth * 24 / fullwidth,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: sizeheight * 12 / fullheight),
                          CustomTextField(
                            controller: emailController,
                            text: 'Email',
                            prefIcon: Icons.email,
                            hintText: 'Masukkan emailmu',
                            suffixIcon: null,
                            maxLines: 1,
                          ),
                          CustomTextField(
                            controller: phoneController,
                            text: 'No. Telepon',
                            prefIcon: Icons.call,
                            hintText: 'Masukkan nomormu',
                            suffixIcon: null,
                            maxLines: 1,
                          ),
                          CustomTextField(
                            controller: passwordController,
                            text: 'Password',
                            prefIcon: Icons.lock,
                            hintText: '********',
                            suffixIcon: Icons.visibility_off,
                            isPassword: true,
                            maxLines: 1,
                          ),
                          DropdownTextfield(
                            judul: 'Universitas',
                            fieldKey: 'university',
                            options: [
                              'Universitas Brawijaya',
                              'Universitas Negeri Malang',
                              'Universitas Muhammadiyah Malang',
                              'Universitas Ma Chung',
                              'Binus University',
                              'UIN Malang',
                            ],
                            hintTxt: '-Pilih Universitas-',
                            prevIcon: Icons.school_outlined,
                            onChanged: (value) {
                              setState(() {
                                selectedUniversity = value;
                              });
                            },
                          ),
                          SizedBox(height: sizeheight * 23 / fullheight),
                          SizedBox(
                            width: sizewidth * 338 / fullwidth,
                            height: sizeheight * 50 / fullheight,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: studeal,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () async {
                                final provider = Provider.of<TextFieldProvider>(
                                  context,
                                  listen: false,
                                );

                                final email = emailController.text.trim();
                                final password = passwordController.text.trim();
                                final phone = phoneController.text.trim();
                                final university = selectedUniversity;

                                
                                if (email.isEmpty ||
                                    password.isEmpty ||
                                    phone.isEmpty ||
                                    university == null ||
                                    university.isEmpty) {
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text("Form Tidak Lengkap"),
                                      content: const Text(
                                        "Harap isi semua form dan pilih universitas.",
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: Text(
                                            "OK",
                                            style: TextStyle(
                                              color: darkStudeal,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                  return;
                                }

                                if (password.length <= 6) {
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: Text("Password Tidak Valid"),
                                      content: Text(
                                        "Password harus lebih dari 6 karakter.",
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: Text(
                                            "OK",
                                            style: TextStyle(
                                              color: darkStudeal,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                  return;
                                }

                                if (!email.endsWith("@gmail.com")) {
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text("Email Tidak Valid"),
                                      content: const Text(
                                        "Isi email mu secara lengkap menggunakan @gmail.com.",
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: Text(
                                            "OK",
                                            style: TextStyle(
                                              color: darkStudeal,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                  return;
                                }

                                
                                try {
                                  // Buat akun di Firebase Auth
                                  final userCredential = await _authService
                                      .signUp(email, password);

                                  if (userCredential == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("Gagal membuat akun"),
                                      ),
                                    );
                                    return;
                                  }

                                  //dapetin user id
                                  final uid = userCredential.uid;

                                  // Buat objek UserModel
                                  final user = UserModel(
                                    uid: uid,
                                    email: email,
                                    telp: phone,
                                    university: university,
                                  );

                                  // Simpan ke Firestore
                                  await _firestoreService.saveUser(user);

                                  if (!mounted) return;

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Pendaftaran berhasil!"),
                                    ),
                                  );
                                  await Future.delayed(Duration(seconds: 2));
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const LoginPage(),
                                    ),
                                  );
                                } catch (e) {
                                  if (!mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Terjadi kesalahan: $e"),
                                    ),
                                  );
                                }
                              },

                              child: const Text(
                                'Daftar',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: sizeheight * 16 / fullheight),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Sudah punya akun? ",
                                style: TextStyle(color: grey, fontSize: 14),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/login',
                                  );
                                },
                                child: Text(
                                  "Masuk",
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
