import 'package:flutter/material.dart';
import 'catalogo.dart';
import 'profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      initialRoute: '/',

      routes: {
        '/': (context) => const Catalogo(),
        '/profile': (context) => const Profile(),
      },

    );
  }
}