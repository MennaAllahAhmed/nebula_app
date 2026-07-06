import 'package:flutter/material.dart';
import 'package:nebula/screens/home.dart';

void main() {
  runApp(const nebula());
}

// ignore: camel_case_types
class nebula extends StatelessWidget {
  const nebula({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: home());
  }
}
