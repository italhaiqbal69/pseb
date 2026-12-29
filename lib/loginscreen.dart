import 'package:flutter/material.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFDAC2),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            Image.asset('assets/practiceImage.png', height: 400, width: 400),
            SizedBox(height: 30),
            Text('Umairs Wedding Hall', style: TextStyle(fontSize: 28)),
            SizedBox(height: 30),
            TextField(
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.email),
                hintText: 'Enter Email',

                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            SizedBox(height: 30),
            TextField(
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.password),
                hintText: 'Enter password',

                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            SizedBox(height: 30),
            InkWell(
              onTap: () {
                print('login');
              },
              child: Container(
                height: 50,
                width: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0xffFFA163),
                ),
                child: Center(
                  child: Text(
                    'Login',
                    style: TextStyle(color: Colors.black, fontSize: 24),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
