import 'package:flutter/material.dart';

class Gridviewpraxtice extends StatelessWidget {
  const Gridviewpraxtice({super.key});

  @override
  Widget build(BuildContext context) {
    const animalImages = [
      'https://images.dog.ceo/breeds/husky/n02110185_1469.jpg', // dog
      'https://cdn2.thecatapi.com/images/b7n.jpg', // cat
      'https://randomfox.ca/images/77.jpg', // fox
      'https://placebear.com/400/400', // bear
      'https://images.dog.ceo/breeds/sharpei/noel.jpg', // dog (sharpei)
    ];
    List<Color> colors = [
      Colors.orange,
      Colors.green,
      Colors.pink,
      Colors.red,
      Colors.yellow,
    ];
    return Scaffold(
      body: GridView.builder(
        itemCount: colors.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 4,
        ),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              color: colors[index],
              child: Image.network(animalImages[index]),
            ),
          );
        },
      ),
    );
  }
}
