import 'package:flutter/material.dart';

import 'screens/details.dart';
import 'screens/home.dart';

// Тука внеси го твојот број на индекс.
const String brojNaIndeks = '231016';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) =>
            const MyHomePage(title: 'Распоред за испити - $brojNaIndeks'),
        '/details': (context) => const DetailsPage(),
      },
    );
  }
}
