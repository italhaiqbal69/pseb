// import 'package:flutter/material.dart';

// class Listpractice extends StatelessWidget {
//   const Listpractice({super.key});

//   @override
//   Widget build(BuildContext context) {
//     List<Color> colors = [
//       Colors.orange,
//       Colors.green,
//       Colors.pink,
//       Colors.red,
//       Colors.yellow,
//       Colors.blue,
//       Colors.brown,
//       Color(0xffFF00FF),
//       Color(0xff722F37),
//     ];
//     return Scaffold(
//       body: ListView(
//         children: [
//           Container(height: 100, color: Colors.pink),
//           Container(height: 100, color: Colors.green),
//           Container(height: 100, color: Colors.blue),
//           Container(height: 100, color: Colors.red),
//           Container(height: 100, color: Colors.yellow),
//           Container(height: 100, color: Colors.amber),
//           Container(height: 100, color: Colors.purple),
//           Container(height: 100, color: Colors.black),
//           Container(height: 100, color: Colors.deepOrange),
//           Container(height: 100, color: Colors.teal),
//           Container(height: 100, color: Colors.grey),
//           Container(height: 100, color: Colors.orange),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class DynamicListPractice extends StatelessWidget {
  const DynamicListPractice({super.key});

  @override
  Widget build(BuildContext context) {
    List<Color> colors = [
      Colors.orange,
      Colors.green,
      Colors.pink,
      Colors.red,
      Colors.yellow,
      Colors.blue,
      Colors.brown,
      Color(0xffFF00FF),
      Color(0xff722F37),
      Color(0xff919798),
    ];
    return Scaffold(
      body: ListView.builder(
        itemCount: colors.length,
        itemBuilder: (context, i) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(height: 100, color: colors[i]),
          );
        },
      ),
    );
  }
}
