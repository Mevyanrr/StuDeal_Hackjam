import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/widgets/custom_clipper.dart';
import 'package:studeal/widgets/produk_saya_card.dart';
import 'package:studeal/pages/user/beranda.dart';
import 'package:studeal/pages/user/chat_page.dart';
import 'package:studeal/services/firestore_service.dart';

enum OpsiPengiriman { cod, instant }

enum MetodeBayar { cod, qris }

class CheckoutPage extends StatefulWidget {
  final String image;
  final String price;
  final String title;
  final String docId;
  final String productId;

  const CheckoutPage({
    super.key,
    required this.image,
    required this.price,
    required this.title,
    required this.docId,
    required this.productId,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  OpsiPengiriman? _pengiriman = OpsiPengiriman.cod;
  MetodeBayar? _bayar = MetodeBayar.cod;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;

    double price = double.tryParse(widget.price) ?? 0.0;
    int totalPrice = price.toInt() + 2000;

    return Scaffold(
      backgroundColor: Colors.white,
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
          'Checkout',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProdukSayaCard(
              image: widget.image,
              namaProduk: widget.title,
              price: widget.price,
              status: null,
            ),
            const SizedBox(height: 20),

            // Opsi Pengiriman
            Row(
              children: [
                Image.asset('assets/images/opsikirim.png', height: 20),
                const SizedBox(width: 8),
                const Text(
                  'Opsi Pengiriman',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            RadioListTile<OpsiPengiriman>(
              title: const Text(
                'COD (Ambil ditempat)',
                style: TextStyle(fontSize: 12),
              ),
              value: OpsiPengiriman.cod,
              groupValue: _pengiriman,
              onChanged: (val) => setState(() => _pengiriman = val),
            ),
            RadioListTile<OpsiPengiriman>(
              title: const Text(
                'Instant (GoSend, GrabExpress, dll)',
                style: TextStyle(fontSize: 12),
              ),
              value: OpsiPengiriman.instant,
              groupValue: _pengiriman,
              onChanged: (val) => setState(() => _pengiriman = val),
            ),
            const Divider(),

            // Metode Pembayaran
            Row(
              children: const [
                Icon(Icons.account_balance_wallet, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  'Metode Pembayaran',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            RadioListTile<MetodeBayar>(
              title: const Text(
                'COD (Bayar ditempat)',
                style: TextStyle(fontSize: 12),
              ),
              value: MetodeBayar.cod,
              groupValue: _bayar,
              onChanged: (val) => setState(() => _bayar = val),
            ),
            RadioListTile<MetodeBayar>(
              title: const Text('QRIS', style: TextStyle(fontSize: 12)),
              value: MetodeBayar.qris,
              groupValue: _bayar,
              onChanged: (val) => setState(() => _bayar = val),
            ),
            const Divider(),

            const Text(
              'Rincian Pembayaran',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Subtotal Pembayaran',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
                Text(
                  'Rp${price.toInt()}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Subtotal Pengiriman',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
                Text(
                  '-',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Biaya Layanan',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
                Text(
                  'Rp2000',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Diskon Poin Studeal',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
                Text(
                  '-',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Pembayaran',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                Text(
                  'Rp$totalPrice',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 100), // biar ga ketiban bottom bar
          ],
        ),
      ),

      // Bottom Bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Total pembayaran',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Rp$totalPrice',
                  style: TextStyle(
                    color: studeal,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: studeal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () async {
                try {
                  final uid = FirebaseAuth.instance.currentUser!.uid;

                  await FirestoreService().checkoutProduct(
                    userId: uid,
                    productId: widget.productId,
                    title: widget.title,
                    imageUrl: widget.image,
                    price: widget.price,
                  );

                  if (!mounted) return;
                  showDialog(
                    context: context,
                    builder: (_) => Dialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: SizedBox(
                        width: 348,
                        height: 348,

                        child: Column(
                          children: [
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                ClipPath(
                                  clipper: CustomPathClipper(),
                                  child: Container(
                                    height: 190,
                                    width: double.infinity,
                                    color: hijausoft,
                                  ),
                                ),

                                Container(
                                  width: double.infinity,
                                  margin: EdgeInsets.only(top: 30),
                                  child: Text(
                                    "Pesananmu Berhasil dibuat!",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.green,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),

                                Positioned(
                                  top: 110,
                                  left: 0,
                                  right: 0,
                                  child: Center(
                                    child: CircleAvatar(
                                      radius: 35,
                                      backgroundColor: studeal,

                                      child: Center(
                                        child: Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 50,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 35),
                            GestureDetector(
                              onTap: () async {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const ChatPage(),
                                  ),
                                );
                              },
                              child: Container(
                                width: 235,
                                height: 38,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.green,
                                    width: 1.5,
                                  ),
                                ),
                                child: const Center(
                                  child: Text(
                                    'Chat Penjual',
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: 12),
                            GestureDetector(
                              onTap: () async {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Beranda(),
                                  ),
                                );
                              },
                              child: Container(
                                width: 235,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Center(
                                  child: Text(
                                    'Kembali ke Beranda',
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
                } catch (e) {
                  if (!mounted) return;
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Gagal checkout: $e")));
                }
              },

              child: const Text(
                'Buat Pesanan',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
