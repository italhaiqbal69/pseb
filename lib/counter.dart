import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pseb_app/counter_provider.dart';

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  @override
  Widget build(BuildContext context) {
    print('rebuild');
    return Scaffold(
      backgroundColor: Colors.yellow,
      body: Center(
        child: Consumer<CounterProvider>(
          builder: (context, obj, child) {
            return Text(
              obj.count.toString(),
              style: TextStyle(fontSize: 100, color: Colors.pink),
            );
          },
        ),
      ),
      floatingActionButton: Consumer<CounterProvider>(
        builder: (context, value, child) {
          return FloatingActionButton(
            onPressed: () {
              value.increment();
            },
            child: Icon(Icons.add, color: Colors.black),
          );
        },
      ),
    );
  }
}
