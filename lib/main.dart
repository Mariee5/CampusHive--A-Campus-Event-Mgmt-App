import 'package:flutter/material.dart';
import 'splash.dart'; // Ensure this matches your file name

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Campus Hive',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashWidget(),
    );
  }
}
