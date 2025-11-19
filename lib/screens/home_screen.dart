import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_book/auth/register.dart';
import 'package:flutter_firebase_book/screens/Addbooks.dart';

class homescreen extends StatefulWidget {
  const homescreen({super.key});

  @override
  State<homescreen> createState() => _homescreenState();
}

class _homescreenState extends State<homescreen> {
  FirebaseAuth auth = FirebaseAuth.instance;
  final dbref = FirebaseFirestore.instance.collection("books");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Addbooks(book: null)),
              );
            },
            icon: Icon(Icons.add),
          ),

          IconButton(
            onPressed: () {
              auth.signOut();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => register()),
              );
            },
            icon: Icon(Icons.door_back_door),
          ),
        ],
      ),
      body: StreamBuilder(
        stream: dbref.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.data != null) {
            List<Map<String, dynamic>> books = [];
            for (var doc in snapshot.data!.docs) {
              books.add(doc.data());
            }

            return ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Addbooks(book: book),
                      ),
                    );
                  },
                  title: Text(book['author']),
                  subtitle: Text(book['title']),
                  trailing: Text(book['rating']),
                  leading: IconButton(
                    onPressed: () {
                      dbref.doc(book['id']).delete();
                    },
                    icon: Icon(Icons.delete),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
