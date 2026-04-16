import 'package:flutter/material.dart';

class ContadorPage extends StatefulWidget {
  const ContadorPage({super.key});

  @override
  State<ContadorPage> createState() => _ContadorPageState();
}

class _ContadorPageState extends State<ContadorPage> {
  int contador = 0;

  void incrementar() {
    setState(() {
      contador++;
    });
  }

  void decrementar() {
    setState(() {
      if (contador > 0) {
        contador--;
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contador')),
      body: Center(
        child: 
        Center(child: Column(
          children: [
            Text('Voce clicou no botão essa quantidade de vezes:'),
            ElevatedButton(
              onPressed: incrementar,
              child: Text('+'),
            ),
            Text(contador.toString()),
            ElevatedButton(
              onPressed: decrementar,
              child: Text('-'),
            )
          ],
        ),) 
      ),
    );
  }
}