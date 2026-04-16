import 'package:flutter/material.dart';

class DetalhesPage extends StatelessWidget {
  final String item;

  const DetalhesPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes')),
      body: Center(
        child: Text(item),
      ),
    );
  }
}