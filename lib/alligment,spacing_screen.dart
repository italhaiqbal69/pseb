import 'package:flutter/material.dart';

class SpacingAndAllignments extends StatelessWidget {
  const SpacingAndAllignments({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFAE6FA),
      body: Center(
        child: Container(
          height: 300,
          width: 300,
          decoration: BoxDecoration(
            color: Colors.purple,
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              begin: AlignmentGeometry.topLeft,
              end: AlignmentGeometry.bottomLeft,
              colors: [
                Colors.deepPurple,
                Colors.orange,
                Colors.yellow,
                Colors.blue,
                Colors.green,
                Colors.indigo,
                Colors.red,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.pink.withOpacity(0.6),
                spreadRadius: 8,
                blurRadius: 16,
                offset: Offset(-20, 30),
              ),
            ],
            border: Border.all(color: Colors.white, width: 6),
          ),
        ),
      ),
    );
  }
}
