import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/doc_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => DocProvider(),
      child: const SphinextApp(),
    ),
  );
}

class SphinextApp extends StatelessWidget {
  const SphinextApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sphinext',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}
