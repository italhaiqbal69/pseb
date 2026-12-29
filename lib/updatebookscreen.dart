import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Updatebookscreen extends StatefulWidget {
  String bookname;
  String author;
  String price;
  String image;
  String docId;

  Updatebookscreen({
    required this.bookname,
    required this.author,
    required this.price,
    required this.image,
    required this.docId,
    super.key,
  });

  @override
  State<Updatebookscreen> createState() => _UpdatebookscreenState();
}

class _UpdatebookscreenState extends State<Updatebookscreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController authorController = TextEditingController();
  TextEditingController imageController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState

    nameController = TextEditingController(text: widget.bookname);
    priceController = TextEditingController(text: widget.author);
    authorController = TextEditingController(text: widget.price);
    imageController = TextEditingController(text: widget.image);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
            child: TextField(
              controller: nameController,
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
            child: TextField(
              controller: authorController,
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
            child: TextField(
              controller: priceController,
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
            child: TextField(
              controller: imageController,
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
            child: GestureDetector(
              onTap: () async {
                await FirebaseFirestore.instance
                    .collection('Books')
                    .doc(widget.docId)
                    .update({
                      'BookName': nameController.text.trim(),
                      'BookPrice': priceController.text.trim(),
                      'Bookauthor': authorController.text.trim(),
                      'Image': imageController.text.trim(),
                    });
                Navigator.pop(context);
              },
              child: Container(
                height: 50,
                width: double.infinity,
                color: Colors.pink,
                child: Center(
                  child: Text(
                    'Update Data',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
