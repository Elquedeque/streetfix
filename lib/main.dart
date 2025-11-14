import 'package:flutter/material.dart';
import 'screens/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StreetFix',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Aquí llamas a la clase que está en el otro archivo
      home: const LoginScreen(),
    );
  }
}
