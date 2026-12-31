import 'package:flutter/material.dart';
import 'simple_widget/base/button/button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SimpleWidget for Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const DemoPage(),
    );
  }
}

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SimpleWidget for Flutter'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'SimpleWidget Flutter Demo',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20),
            SButton(
              type: SButtonType.primary,
              child: Text('Primary'),
            ),
            SizedBox(height: 10),
            SButton(
              type: SButtonType.success,
              child: Text('Success'),
            ),
            SizedBox(height: 10),
            SButton(
              type: SButtonType.danger,
              child: Text('Danger'),
            ),
          ],
        ),
      ),
    );
  }
}