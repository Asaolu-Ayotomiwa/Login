import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:login/pages/auth_page.dart';
import 'package:login/pages/home_page.dart';
import 'package:login/pages/login_page.dart';
import 'package:login/pages/profile_page.dart';
import 'package:login/pages/register_page.dart';
import 'package:login/pages/users_page.dart';
import 'firebase_options.dart'; // will be generated using flutterfire configure

void main() async {
  // Ensures that plugin services are initialized before using Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase before running the app
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthPage(),
      theme: ThemeData(primarySwatch: Colors.lightGreen),
      routes: {
        "/home_page":(context) => HomePage(),
        "/profile_page":(context) => ProfilePage(),
        "/users_page":(context) => UsersPage(),
        "/auth_page":(context) => AuthPage(),
      },
    );
  }
}
