import 'package:flutter/material.dart';

import 'person.dart';
import 'teacher.dart';

void main() {
  runApp(const SampleApp());
}

class SampleApp extends StatelessWidget {
  const SampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    final Person teacher = Teacher('Anna', 35, 'Math');
    return MaterialApp(
      title: 'Sample Flutter',
      home: Scaffold(
        appBar: AppBar(title: const Text('Sample Flutter')),
        body: Center(child: Text(teacher.describe())),
      ),
    );
  }
}
