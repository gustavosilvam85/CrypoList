import 'package:flutter/material.dart';
import '../models/crypto.dart';

class DetailsPage extends StatelessWidget {
  final Crypto crypto;

  const DetailsPage({super.key, required this.crypto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(crypto.nome)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nome: ${crypto.nome}"),
            Text("Símbolo: ${crypto.simbolo}"),
            Text("Preço: ${crypto.preco}"),
          ],
        ),
      ),
    );
  }
}
