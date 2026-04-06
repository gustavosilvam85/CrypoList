class Crypto {
  String nome;
  String simbolo;
  double preco;
  double quantidade;

  Crypto({
    required this.nome,
    required this.simbolo,
    required this.preco,
    required this.quantidade,
  });

  // Converter para Map (útil futuramente)
  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'simbolo': simbolo,
      'preco': preco,
      'quantidade': quantidade,
    };
  }

  // Criar objeto a partir de Map
  factory Crypto.fromMap(Map<String, dynamic> map) {
    return Crypto(
      nome: map['nome'],
      simbolo: map['simbolo'],
      preco: map['preco'],
      quantidade: map['quantidade'],
    );
  }
}
