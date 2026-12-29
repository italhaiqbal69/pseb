import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:pseb_app/updatebookscreen.dart';

class Readallbook extends StatefulWidget {
  const Readallbook({super.key});

  @override
  State<Readallbook> createState() => _ReadallbookState();
}

class _ReadallbookState extends State<Readallbook> {
  final Color backgroundColor = const Color(0xFFF8F5EF);
  final Color primaryColor = const Color(0xFF244B3C);
  final Color headingColor = const Color(0xFF292D29);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 25, 22, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'YOUR LITTLE LIBRARY',
                        style: TextStyle(
                          fontSize: 11,
                          letterSpacing: 2,
                          color: primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Discover Books.',
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                          color: headingColor,
                        ),
                      ),
                    ],
                  ),

                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.auto_stories_rounded,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ],
              ),
            ),

            // SUBTITLE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                'A cozy place for your next favorite story.',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),
            ),

            const SizedBox(height: 28),

            // SECTION TITLE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Explore Collection',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: headingColor,
                    ),
                  ),

                  Icon(Icons.grid_view_rounded, color: primaryColor),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // BOOK COLLECTION
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('Books')
                    .snapshots(),

                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text(
                        'Something went wrong!',
                        style: TextStyle(color: Colors.red),
                      ),
                    );
                  }

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(color: primaryColor),
                    );
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.menu_book_rounded,
                            size: 65,
                            color: primaryColor,
                          ),

                          const SizedBox(height: 15),

                          Text(
                            'No Books Available',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: headingColor,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            'Your book collection is empty.',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    );
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.fromLTRB(18, 5, 18, 25),

                    itemCount: snapshot.data!.docs.length,

                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.62,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 18,
                        ),

                    itemBuilder: (context, index) {
                      final book = snapshot.data!.docs[index];

                      final bookName = book.data() is Map<String, dynamic>
                          ? (book.data() as Map<String, dynamic>)['BookName']
                                    ?.toString() ??
                                'Unknown Book'
                          : 'Unknown Book';

                      final author = book.data() is Map<String, dynamic>
                          ? (book.data() as Map<String, dynamic>)['Bookauthor']
                                    ?.toString() ??
                                'Unknown Author'
                          : 'Unknown Author';

                      final price = book.data() is Map<String, dynamic>
                          ? (book.data() as Map<String, dynamic>)['BookPrice']
                                    ?.toString() ??
                                '0'
                          : '0';

                      final image = book.data() is Map<String, dynamic>
                          ? (book.data() as Map<String, dynamic>)['Image']
                                    ?.toString() ??
                                ''
                          : '';

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Updatebookscreen(
                                docId: snapshot.data!.docs[index].id,
                                bookname:
                                    snapshot.data!.docs[index]['BookName'],
                                author:
                                    snapshot.data!.docs[index]['Bookauthor'],
                                price: snapshot.data!.docs[index]['BookPrice'],
                                image: snapshot.data!.docs[index]['Image'],
                              ),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 12,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // BOOK IMAGE
                              Expanded(
                                flex: 6,
                                child: Container(
                                  width: double.infinity,
                                  margin: const EdgeInsets.all(9),

                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF1EEE7),
                                    borderRadius: BorderRadius.circular(14),
                                  ),

                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(14),

                                    child: image.isNotEmpty
                                        ? Image.network(
                                            image,
                                            width: double.infinity,
                                            fit: BoxFit.cover,

                                            errorBuilder:
                                                (context, error, stackTrace) {
                                                  return const Center(
                                                    child: Icon(
                                                      Icons.menu_book_rounded,
                                                      size: 45,
                                                      color: Color(0xFF244B3C),
                                                    ),
                                                  );
                                                },
                                          )
                                        : const Center(
                                            child: Icon(
                                              Icons.menu_book_rounded,
                                              size: 45,
                                              color: Color(0xFF244B3C),
                                            ),
                                          ),
                                  ),
                                ),
                              ),

                              // BOOK DETAILS
                              Expanded(
                                flex: 4,
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    12,
                                    3,
                                    12,
                                    12,
                                  ),

                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        bookName,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,

                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                          color: headingColor,
                                        ),
                                      ),

                                      const SizedBox(height: 5),

                                      Text(
                                        author,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,

                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),

                                      const Spacer(),

                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Flexible(
                                            child: Text(
                                              'Rs. $price',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,

                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                color: primaryColor,
                                              ),
                                            ),
                                          ),

                                          InkWell(
                                            onTap: () {
                                              FirebaseFirestore.instance
                                                  .collection('Books')
                                                  .doc(
                                                    snapshot
                                                        .data!
                                                        .docs[index]
                                                        .id,
                                                  )
                                                  .delete();
                                            },
                                            child: Icon(
                                              Icons.delete,
                                              color: primaryColor,
                                              size: 18,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
