import 'package:flutter/material.dart';

// void main() {
//   runApp(const counterapp());
// }

// ignore: camel_case_types
class counterapp extends StatelessWidget {
  const counterapp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: counter(),
    );
  }
}

class counter extends StatefulWidget {
  const counter({super.key});

  @override
  State<counter> createState() => _counterState();
}

class _counterState extends State<counter> {
  int counter = 0;
  void incremeent() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("$counter", style: TextStyle(fontSize: 20)),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: incremeent,
        child: const Icon(Icons.add),
      ),
    );
  }
}
