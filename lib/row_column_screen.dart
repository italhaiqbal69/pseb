import 'package:flutter/material.dart';

class RowColumnScreen extends StatelessWidget {
  const RowColumnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text('Row and Column', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),

      body: Column(
        children: [
          Container(
            height: 100,
            color: Colors.green,
            child: Center(
              child: Text(
                'Green',
                style: TextStyle(fontSize: 50, color: Colors.white),
              ),
            ),
          ),
          Row(
            children: [
              Container(
                height: 100,
                width: 120,
                color: Colors.cyan,
                child: Center(
                  child: Text(
                    'Cyan',
                    style: TextStyle(fontSize: 24, color: Colors.white),
                  ),
                ),
              ),
              Container(
                height: 100,
                width: 290,
                color: Colors.red,
                child: Center(
                  child: Text(
                    'Red',
                    style: TextStyle(fontSize: 24, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          Container(
            height: 500,
            color: Colors.purple,
            child: Center(
              child: Text(
                'Purple',
                style: TextStyle(fontSize: 50, color: Colors.white),
              ),
            ),
          ),
          Container(
            height: 100,
            color: Colors.blue,
            child: Center(
              child: Text(
                'Blue',
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
