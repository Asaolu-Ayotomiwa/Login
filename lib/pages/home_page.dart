import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:login/components/my_drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});


  @override
  Widget build(BuildContext context) {
    //  Define the current user inside build()
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 0,
        title: Center(
          child: Padding(
            padding: const EdgeInsets.only(right: 30.0),
            child: Text(
              'Home',
              style: TextStyle(
                fontSize: 30,
              ),
            ),
          ),
        ),
      ),
      drawer: MyDrawer(),
      body: Text(
        user != null ? "${user.email}" : "No user is currently logged in",
        style: TextStyle(fontSize: 28),
      ),
    );
  }
}
