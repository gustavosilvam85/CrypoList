class Crypto {
  String nome;
  String simbolo;
  double preco;

  Crypto({required this.nome, required this.simbolo, required this.preco});

  // Converter para Map (útil futuramente)
  Map<String, dynamic> toMap() {
    return {'nome': nome, 'simbolo': simbolo, 'preco': preco};
  }

  // Criar objeto a partir de Map
  factory Crypto.fromMap(Map<String, dynamic> map) {
    return Crypto(
      nome: map['nome'],
      simbolo: map['simbolo'],
      preco: map['preco'],
    );
  }
}
