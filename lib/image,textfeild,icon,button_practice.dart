import 'package:flutter/material.dart';

class MainDesign extends StatelessWidget {
  const MainDesign({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 600,
          width: double.infinity,

          decoration: BoxDecoration(
            color: Colors.pink,
            borderRadius: BorderRadius.circular(50),
            image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage('assets/images (5).jpg'),
            ),
          ),
          child: Image.asset('assets/practiceImage.png'),
        ),
      ),
    );
  }
}
