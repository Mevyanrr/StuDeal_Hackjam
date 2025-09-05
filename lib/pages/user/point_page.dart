import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';

class PointPage extends StatelessWidget {
  const PointPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
      backgroundColor: studeal,
      centerTitle: true,
      toolbarHeight: kToolbarHeight,
      automaticallyImplyLeading: false,
       leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Icon(Icons.arrow_back_ios_new, color: Colors.white),
            ),
      title: Text('Poinku', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),),
      
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Stay tune, lagi proses dikembangkan developer')
          ],
        ),
      ),
    );
  }
}