import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/pages/auth/login.dart';
import 'package:studeal/pages/user/onboarding1.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            studeal, 
            darkStudeal, 
          ],
        ),
      ),
      child: AnimatedSplashScreen(
        splash: Image.asset("assets/images/logostar.png", width: 92, height: 92,),
        nextScreen: Onboarding1(),
        splashTransition: SplashTransition.fadeTransition,
        duration: 3000,
        backgroundColor: Colors.transparent, 
      ),
    );
  }
}
