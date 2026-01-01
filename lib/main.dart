import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'constands.dart';
import 'home.dart';
import 'login_screen.dart';

// user UID
// XIjCcWQv26Um3rbmIk7yY1YTz9h1

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
      title: appName,
    );
  }
}
