import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/pages/auth/login.dart';

class CustomOnboarding extends StatefulWidget {
  final Widget? backIcon;
  final String lewati;
  final String image;
  final String txtfitur;
  final String deskripsi;
  final String txtbutton;
  final VoidCallback nextPage;
  final int totalPage;
  final int currentPage;

  const CustomOnboarding({
    super.key,
    required this.backIcon,
    required this.lewati,
    required this.image,
    required this.txtfitur,
    required this.deskripsi,
    required this.txtbutton,
    required this.totalPage,
    required this.currentPage,
    required this.nextPage,
  });

  @override
  State<CustomOnboarding> createState() => _CustomOnboardingState();
}

class _CustomOnboardingState extends State<CustomOnboarding> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    const fullheight = 917;
    const fullwidth = 412;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: sizewidth * 23 / fullwidth,
              right: sizewidth * 23 / fullwidth,
              top: sizeheight * 74 / fullheight,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: widget.backIcon ?? SizedBox(),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  child: Text(
                    widget.lewati,
                    style: TextStyle(
                      color: studeal,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: sizeheight * 50 / fullheight),

          Image.asset(
            widget.image,
            height: sizeheight * 298 / fullheight,
            width: sizewidth * 298 / fullwidth,
          ),

          const SizedBox(height: 20),
          Expanded(
            child: Stack(
              children: [
                ClipPath(
                  clipper: TopCurveClipper(),
                  child: Container(color: studeal.withOpacity(0.2)),
                ),
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: sizewidth * 20 / fullwidth,
                      vertical: sizeheight * 40 / fullheight,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.txtfitur,
                          style: TextStyle(
                            fontSize: 20,
                            color: studeal,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          widget.deskripsi,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 30),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            widget.totalPage,
                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              width: widget.currentPage == index ? 32 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: widget.currentPage == index
                                    ? studeal
                                    : softStudeal,
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        ElevatedButton(
                          onPressed: widget.nextPage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: studeal,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            minimumSize: Size(
                              sizewidth * 350 / fullwidth,
                              sizeheight * 50 / fullheight,
                            ),
                          ),
                          child: Text(
                            widget.txtbutton,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, 100);
    path.quadraticBezierTo(size.width / 2, 0, size.width, 100);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
