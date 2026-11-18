import 'dart:async';

import 'package:bhagavadgita/auth/onboardingscreens.dart';
import 'package:bhagavadgita/reusablewidgets/logowidget.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>OnboardingScreen()));
    });
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/splashscreen.jpg',fit: BoxFit.cover, ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20, ),
             child: Column(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
               children: [
                  Column(
                    children: [
                     CustomCircleContainer(
  child: Image.asset(
    'assets/images/logobh.webp',
    fit: BoxFit.cover,
  ),
),

                     SizedBox(height: 5),

                        Text(
                        'BHAGVAD GITA', style: TextStyle(color: Color(0xFFFFD45C),fontSize: 25,
                          fontWeight: FontWeight.bold,letterSpacing: 1.5,),
                      ),
                         SizedBox(height: 3),
                         Text(
                        'Ananda Adhyathmika Satsung', style: TextStyle(color: Colors.white,
                          fontSize: 20,),
                      ),
                    ],
                  ),
                      Text(
                        'Timeless Wisdom\nfor a Better You',textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xFFFFD45C),fontSize: 25,fontWeight: FontWeight.bold,
                          height:1.5,
                        ),
                      ),
                   
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

