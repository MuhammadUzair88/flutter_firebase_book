import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_book/screens/home_screen.dart';

class Addbooks extends StatefulWidget {
  final Map<String, dynamic>? book;

  const Addbooks({super.key, required this.book});

  @override
  State<Addbooks> createState() => _AddbooksState();
}

class _AddbooksState extends State<Addbooks> {
  TextEditingController author = TextEditingController();
  TextEditingController title = TextEditingController();
  TextEditingController rating = TextEditingController();

  final deref = FirebaseFirestore.instance.collection("Books");

  void initState() {
    super.initState();

    // IF book exists → update mode
    if (widget.book != null) {
      author.text = widget.book!['author'];
      title.text = widget.book!['title'];
      rating.text = widget.book!['rating'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          TextFormField(
            controller: author,
            decoration: InputDecoration(label: Text("Author")),
          ),
          TextFormField(
            controller: title,
            decoration: InputDecoration(label: Text("Title")),
          ),
          TextFormField(
            controller: rating,
            decoration: InputDecoration(label: Text("Rating")),
          ),

          ElevatedButton(
            onPressed: () async {
              // FIXED ID
              String id = DateTime.now().millisecondsSinceEpoch.toString();

              if (widget.book == null) {
                await deref.doc(id).set({
                  'id': id,
                  'author': author.text,
                  'title': title.text,
                  'rating': rating.text,
                });
              } else {
                await deref.doc(widget.book!['id']).update({
                  'author': author.text,
                  'title': title.text,
                  'rating': rating.text,
                });
              }

              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => homescreen()),
              );
            },
            child: Text("Addbook"),
          ),
        ],
      ),
    );
  }
}
