import 'package:flutter/material.dart';
import '../models/crypto.dart';

class CryptoFormPage extends StatefulWidget {
  const CryptoFormPage({super.key});

  @override
  State<CryptoFormPage> createState() => _CryptoFormPageState();
}

class _CryptoFormPageState extends State<CryptoFormPage> {
  final nomeController = TextEditingController();
  final simboloController = TextEditingController();
  final precoController = TextEditingController();

  void salvar() {
    final crypto = Crypto(
      nome: nomeController.text,
      simbolo: simboloController.text,
      preco: double.parse(precoController.text),
    );

    Navigator.pop(context, crypto);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Adicionar Cripto")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nomeController,
              decoration: InputDecoration(labelText: "Nome"),
            ),
            TextField(
              controller: simboloController,
              decoration: InputDecoration(labelText: "Símbolo"),
            ),
            TextField(
              controller: precoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Preço"),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: salvar, child: Text("Salvar")),
          ],
        ),
      ),
    );
  }
}
