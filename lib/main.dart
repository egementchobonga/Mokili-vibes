
import 'package:flutter/material.dart';

void main() {
  runApp(const MokiliVibesApp());
}

class MokiliVibesApp extends StatelessWidget {
  const MokiliVibesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mokili Vibes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(
          child: Text(
            'Mokili Vibes 🇨🇩',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
