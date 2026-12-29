import 'package:flutter/material.dart';

class SelectiveWidget extends StatefulWidget {
  const SelectiveWidget({super.key});

  @override
  State<SelectiveWidget> createState() => _SelectiveWidgetState();
}

class _SelectiveWidgetState extends State<SelectiveWidget> {
  bool isON = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 300, horizontal: 100),
        child: Column(
          children: [
            Switch(
              value: isON,
              onChanged: (value) {
                isON = value;
                setState(() {});
              },
            ),

            Checkbox(
              value: isON,
              onChanged: (value) {
                isON = value!;
                setState(() {});
              },
            ),
          ],
        ),
      ),
    );
  }
}
