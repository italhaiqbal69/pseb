import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final authorController = TextEditingController();
  final imageController = TextEditingController();

  bool isLoading = false;

  Future<void> addBook() async {
    setState(() {
      isLoading = true;
    });

    try {
      // await FirebaseFirestore.instance.collection('books').add({
      //   'name': nameController.text.trim(),
      //   'price': double.parse(priceController.text.trim()),
      //   'author': authorController.text.trim(),
      //   'image': imageController.text.trim(),
      // });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Book added successfully!')));

      nameController.clear();
      priceController.clear();
      authorController.clear();
      imageController.clear();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F0),

      appBar: AppBar(
        title: const Text('Add New Book'),
        backgroundColor: const Color(0xFF244B3C),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(
                Icons.library_add,
                size: 70,
                color: Color(0xFF244B3C),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Book Information',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF244B3C),
              ),
            ),

            const SizedBox(height: 25),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Book Name',
                hintText: 'Enter book name',
                prefixIcon: Icon(Icons.book),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 18),

            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Price',
                hintText: 'Enter book price',
                prefixIcon: Icon(Icons.currency_exchange),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 18),

            TextField(
              controller: authorController,
              decoration: const InputDecoration(
                labelText: 'Author',
                hintText: 'Enter author name',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 18),

            TextField(
              controller: imageController,
              decoration: const InputDecoration(
                labelText: 'Image URL',
                hintText: 'Paste book image link',
                prefixIcon: Icon(Icons.image),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () async {
                  await FirebaseFirestore.instance
                      .collection('Books')
                      .doc()
                      .set({
                        'BookName': nameController.text.trim(),
                        'BookPrice': priceController.text.trim(),
                        'Bookauthor': authorController.text.trim(),
                        'Image': imageController.text.trim(),
                      });
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF244B3C),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        'Add Book',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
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
