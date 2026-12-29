import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Stackpractice extends StatelessWidget {
  const Stackpractice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            color: Color(0xffFBF6EC),
          ),

          Positioned(
            top: 150,
            left: 70,
            child: Text(
              'Prince and Queen',
              style: GoogleFonts.pacifico(
                fontSize: 40,
                color: Color(0xff5A0F1A),
              ),
            ),
          ),
          Positioned(
            top: 500,
            // left: 20,
            // right: 0,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/design_04.jpg'),
                ),
                color: Color(0xff1F5E4A),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(120),
                  topRight: Radius.circular(120),
                ),
              ),
              height: 1000,
              width: 417,
            ),
          ),

          Positioned(
            top: 100,
            left: 30,
            child: Image.asset('assets/practiceImage.png'),
          ),

          Positioned(
            top: 600,
            left: 50,
            child: Text(
              '''PrAbdullah & Queen
are getting married

Sun, 5 April 2026 · 4:00 PM
Kohat Road, Peshawar

RSVP · +92 300 1234567''',
              textAlign: TextAlign.center,
              style: GoogleFonts.pacifico(fontSize: 24, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
