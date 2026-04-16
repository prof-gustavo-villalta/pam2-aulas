import 'package:flutter/material.dart';

class Aula4Produto {
  final String nome;
  final int preco;
  final String descricao;
  final String imageURL;

  Aula4Produto({
    required this.nome,
    required this.preco,
    required this.descricao,
    required this.imageURL,
  });
}

var listaProdutosPadrao = [
  Aula4Produto(
    nome: "Coca-cola zero 350ml",
    preco: 10,
    descricao: "Lata de Coca-cola, 350ml",
    imageURL:
        "https://http2.mlstatic.com/D_NQ_NP_2X_633757-MLA99366941846_112025-F.webp",
  ),
  Aula4Produto(
    nome: "Salgado de Queijo",
    preco: 7,
    descricao: "Salgado assado de queijo",
    imageURL:
        'https://cheiodesabor.com.br/wp-content/uploads/2024/08/Massa-de-Salgado-Assado-vem-conferir-essa-Massa-Leve-e-768x432.jpg',
  ),
];

class Aula4Page extends StatelessWidget {
  const Aula4Page({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          bottom: const TabBar(
            tabs: [
              Tab(text: "ListView.builder"),
              Tab(text: "Cards"),
            ],
          ),
          title: const Text('Aula 4'),
        ),
        body: const TabBarView(children: [Aula4ListViewTab(), Aula4CardsTab()]),
      ),
      //Aula4ListViewTab(),
    );
  }
}

class Aula4CardsTab extends StatelessWidget {
  const Aula4CardsTab({super.key});

  @override
  Widget build(BuildContext context) {
    var cardProducts = listaProdutosPadrao.map((e) {
      var image = InkWell(
        hoverColor: Colors.orange,
        splashColor: Colors.red,
        focusColor: Colors.yellow,
        highlightColor: Colors.purple,
        child: Container(
          width: 80,
          height: 80,
          alignment: Alignment.center,
          child: CircleAvatar(foregroundImage: NetworkImage(e.imageURL)),
        ),
        onTap: () {
          // Do somthing
        },
      );
      return Card(
        elevation: 8.0,
        color: Colors.grey[300],
        child: SizedBox(
          height: 100,
          width: 300,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              image,
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(e.nome, textAlign: TextAlign.left,),
                  Text(e.descricao),
                  Text('R\$ ${e.preco.toString()}'),
                ],
              ),
            ],
          ),
        ),
      );
    }).toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exemplo Cards'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Center(child: Column(children: cardProducts)),
    );
  }
}

class Aula4ListViewTab extends StatelessWidget {
  const Aula4ListViewTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exemplo ListView.builder'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          var product = listaProdutosPadrao[index];
          var image = InkWell(
            hoverColor: Colors.orange,
            splashColor: Colors.red,
            focusColor: Colors.yellow,
            highlightColor: Colors.purple,
            child: Container(
              width: 80,
              height: 80,
              alignment: Alignment.center,
              child: CircleAvatar(
                foregroundImage: NetworkImage(product.imageURL),
              ),
            ),
            onTap: () {
              // Do somthing
            },
          );

          return ListTile(
            leading: image,
            title: Text(product.nome),
            subtitle: Text(product.descricao),
            trailing: Text('R\$ ${product.preco}'),
          );
        },
        itemCount: listaProdutosPadrao.length,
      ),
    );
  }
}
