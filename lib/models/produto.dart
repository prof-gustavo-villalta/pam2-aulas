class Produto {
  final String nome;
  final double preco;
  final String descricao;
  final String marca;

  Produto({
    required this.nome,
    required this.preco,
    required this.descricao,
    required this.marca,
  });
}

var listaProdutosPadrao = [
  Produto(
    nome: "Coca-cola zero 350ml",
    preco: 8.0,
    descricao: "Lata de Coca-cola, 350ml",
    marca: "Coca-cola",
  ),
  Produto(
    nome: "Pastel de frango com catupiry",
    preco: 7.50,
    descricao: "Saboroso, cremoso e crocante",
    marca: "Pastel do China",
  ),
];