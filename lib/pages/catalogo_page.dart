import 'package:aula04/models/produto.dart';
import 'package:flutter/material.dart';

class CatalogoPage extends StatelessWidget {
  const CatalogoPage({super.key});

  @override
  Widget build(BuildContext context) {
    var listaProdutos = listaProdutosPadrao.map((e) => ListTile(
      title: Text(e.nome),
      subtitle: Text(e.descricao),
      trailing: Text(e.preco.toString()),
    )).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Catalogo')),
      body: Center(
        child: ListView(
              padding: const EdgeInsets.all(8),
              children: listaProdutos
            ),
      ),
    );
  }
}
