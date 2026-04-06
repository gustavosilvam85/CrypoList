import 'package:flutter/material.dart';
import '../models/crypto.dart';
import '../widgets/custom_text_field.dart';
import 'package:google_fonts/google_fonts.dart';

class CryptoFormPage extends StatefulWidget {
  const CryptoFormPage({super.key});

  @override
  State<CryptoFormPage> createState() => _CryptoFormPageState();
}

class _CryptoFormPageState extends State<CryptoFormPage> {
  final nomeController = TextEditingController();
  final simboloController = TextEditingController();
  final precoController = TextEditingController();
  final quantidadeController = TextEditingController(); // 👈 corrigido o nome

  void salvar() {
    final crypto = Crypto(
      nome: nomeController.text,
      simbolo: simboloController.text,
      preco: double.parse(precoController.text),
      quantidade: double.parse(quantidadeController.text),
    );
    Navigator.pop(context, crypto);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 3,
        title: Text(
          "Adicionar Cripto",
          style: GoogleFonts.bebasNeue(fontSize: 28),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(label: "Nome", controller: nomeController),
            CustomTextField(
              label: "Símbolo/Ticker",
              controller: simboloController,
            ),
            CustomTextField(
              label: "Preço",
              controller: precoController,
              keyboardType: TextInputType.number,
            ),
            CustomTextField(
              label: "Quantidade",
              controller: quantidadeController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 4),
            ElevatedButton(
              onPressed: salvar,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
              ),
              child: Text(
                "Adicionar",
                style: GoogleFonts.bebasNeue(fontSize: 22, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
