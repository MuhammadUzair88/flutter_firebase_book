import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase_book/screens/home_screen.dart';

// ignore: camel_case_types
class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

// ignore: camel_case_types
class _registerState extends State<register> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  FirebaseAuth auth = FirebaseAuth.instance;

  //function to register a user

  void register() async {
    try {
      await auth.createUserWithEmailAndPassword(
        email: email.text,
        password: password.text,
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => homescreen()),
      );
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          TextFormField(
            controller: name,
            decoration: InputDecoration(label: Text("Name")),
          ),
          TextFormField(
            controller: email,
            decoration: InputDecoration(label: Text("Email")),
          ),
          TextFormField(
            controller: password,
            decoration: InputDecoration(label: Text("Password")),
          ),
          ElevatedButton(
            onPressed: () {
              register();
            },
            child: Text("Register Now"),
          ),
        ],
      ),
    );
  }
}
