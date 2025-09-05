import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/textfield_custom.dart';
import 'package:studeal/models/products_model.dart';
import 'package:studeal/pages/user/eco_detect_page.dart';
import 'package:studeal/providers/textfield_provider.dart';
import 'package:studeal/services/firestore_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/intl.dart';

class JualBarang extends StatefulWidget {
  final File? imageFile;
  final String? description;
  

  const JualBarang({super.key, this.imageFile, this.description});

  @override
  State<JualBarang> createState() => _JualBarangState();
}

class _JualBarangState extends State<JualBarang> {
  final TextEditingController itemcontroller = TextEditingController();
  final TextEditingController desccontroller = TextEditingController();
  final TextEditingController pricecontroller = TextEditingController();
  final TextEditingController imagecontroller = TextEditingController();

  File? _imageFile;

  Future pickImage() async {

    final ImagePicker picker = ImagePicker();

    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _imageFile = File(image.path);
      });
    }
  }
  // upload image to supabase
  Future<String?> uploadImage() async {
    if (_imageFile == null) return null;

    try {
      final fileName = DateTime.now().millisecondsSinceEpoch.toString();
      final path = 'uploads/$fileName.jpg';

      final res = await Supabase.instance.client.storage
          .from('studeal images') 
          .upload(path, _imageFile!);

      if (res.isEmpty) {
        throw Exception("Upload gagal");
      }

      final publicUrl = Supabase.instance.client.storage
          .from('studeal images')
          .getPublicUrl(path);

      return publicUrl;
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error upload: $e")));
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    _imageFile = widget.imageFile; 
    desccontroller.text = widget.description ?? ''; 
  }

  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;

    final formatter = NumberFormat.decimalPattern('id'); 

    return ChangeNotifierProvider(
      create: (_) => TextFieldProvider(),
      child: Consumer<TextFieldProvider>(
        builder: (context, provider, _) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: studeal,
              centerTitle: true,
              toolbarHeight: kToolbarHeight,
              automaticallyImplyLeading: false,
              
              leading: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(Icons.arrow_back_ios_new, color: Colors.white),
              ),
              title: Text(
                'Jual Barang',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 15,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      text: 'Nama Barang',
                      prefIcon: Icons.shopping_bag_outlined,
                      hintText: 'Masukkan nama barangmu',
                      controller: itemcontroller,
                      maxLines: 1,
                    ),

                    SizedBox(height: sizeheight * 12 / fullheight),

                    Text(
                      'Uggah Foto',
                      style: TextStyle(
                        fontFamily: 'poppins',
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                        fontSize: sizewidth * 16 / fullwidth,
                      ),
                    ),

                    SizedBox(height: sizeheight * 8 / fullheight),

                    // _imageFile != null
                    //     ? Image.file(_imageFile!)
                    //     : Text("Image tidak berhasil dipilih"),
                    _imageFile == null
                        ? DottedBorder(
                            options: const RoundedRectDottedBorderOptions(
                              dashPattern: [6, 3],
                              strokeWidth: 2,
                              radius: Radius.circular(10),
                              color: studeal,
                            ),
                            child: SizedBox(
                              width: sizewidth * 410 / fullwidth,
                              height: sizeheight * 212 / fullheight,
                              child: ElevatedButton(
                                onPressed: () async {
                                  await pickImage();
                                  setState(() {});
                                },
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.upload_file_sharp,
                                      color: studeal,
                                      size: 40,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      "Browse File",
                                      style: TextStyle(
                                        color: studeal,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        : DottedBorder(
                            options: RoundedRectDottedBorderOptions(
                              dashPattern: [6, 3],
                              strokeWidth: 2,
                              radius: Radius.circular(10),
                              color: studeal,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: SizedBox(
                                width: sizewidth * 410 / fullwidth,
                                height: sizeheight * 212 / fullheight,
                                child: Image.file(
                                  _imageFile!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),

                    SizedBox(height: sizeheight * 20 / fullheight),

                    CustomTextField(
                      text: 'Deskripsi Barang',
                      prefIcon: null,
                      hintText: 'Masukkan detail barangmu',
                      controller: desccontroller,
                      maxLines: null,
                    ),
                    SizedBox(height: sizeheight * 12 / fullheight),
                    CustomTextField(
                      text: 'Harga Barang',
                      prefIcon: Icons.discount_rounded,
                      hintText: 'Masukkan harga barangmu',
                      controller: pricecontroller,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly, 
                      ],
                      maxLines: 1,
                    ),

                    SizedBox(height: sizeheight * 50 / fullheight),

                    GestureDetector(
                      onTap: () async {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CameraPage(),
                          ),
                        );
                      },
                      child: Container(
                        width: sizewidth * 373 / fullwidth,
                        height: sizeheight * 50 / fullheight,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: studeal, width: 1.5),
                        ),
                        child: Center(
                          child: Text(
                            'Scan dengan Eco-Detect',
                            style: TextStyle(
                              color: studeal,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: sizeheight * 16 / fullheight),
                    GestureDetector(
                      onTap: () async {
                        // if (_imageFile == null) {
                        //   ScaffoldMessenger.of(context).showSnackBar(
                        //     const SnackBar(content: Text("Pilih gambar dulu")),
                        //   );
                        //   return;
                        // }
                        if (itemcontroller.text.trim().isEmpty ||
                            desccontroller.text.trim().isEmpty ||
                            pricecontroller.text.trim().isEmpty ||
                            _imageFile == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Kamu belum mengisi semua form"),
                            ),
                          );
                          return;
                        }

                        final imageUrl = await uploadImage();
                        if (imageUrl == null) return;

                        final uid = FirebaseAuth.instance.currentUser!.uid;

                        final currentUser = await FirestoreService()
                            .getUserById(uid);

                        final product = ProductModel(
                          title: itemcontroller.text.trim(),
                          description: desccontroller.text.trim(),
                          price:
                              double.tryParse(pricecontroller.text.trim()) ??
                              0.0,
                          imageUrl: imageUrl,
                          sellerId: FirebaseAuth
                              .instance
                              .currentUser!
                              .uid,
                          universitas: currentUser.university,
                        );

                        await FirestoreService().addProduct(product);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Produk berhasil disimpan!"),
                          ),
                        );

                        itemcontroller.clear();
                        desccontroller.clear();
                        pricecontroller.clear();
                        setState(() {
                          _imageFile = null;
                        });
                        Navigator.pushReplacementNamed(context, '/beranda');
                      },

                      child: Container(
                        width: sizewidth * 373 / fullwidth,
                        height: sizeheight * 50 / fullheight,
                        decoration: BoxDecoration(
                          color: studeal,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            'Jual Barang',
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
            ),
          );
        },
      ),
    );
  }
}
