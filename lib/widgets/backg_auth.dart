import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';

class BackgroundAuth extends StatelessWidget {
  final String text1;
  final String text2;
  const BackgroundAuth({
    super.key,
    required this.text1,
    required this.text2
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;
    return Container(
      height: sizeheight*302/fullheight,
      width: sizewidth*412/fullwidth,
      color: studeal,
      child:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: sizeheight*100/fullheight, width: sizewidth*127/fullwidth,),
            // SvgPicture.asset('assets/images/logoStuDeal.svg', height: sizeheight*112/fullheight, width: sizewidth*129/fullwidth,),
            Text(text1, style: TextStyle(color: Colors.white, fontSize:sizewidth* 22/fullwidth, fontWeight: FontWeight.w700),),
            Text(text2, style: TextStyle(color: Colors.white, fontSize: sizewidth* 18/fullwidth, fontWeight: FontWeight.w500),)
          ],
        ),
      )
    );
  }
}