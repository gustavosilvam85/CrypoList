import 'package:flutter/material.dart';
import '../models/crypto.dart';
import '../widgets/custom_text_field.dart';
import 'package:google_fonts/google_fonts.dart';

class CryptoFormPage extends StatefulWidget {
  final Crypto? crypto;

  const CryptoFormPage({super.key, this.crypto});

  @override
  State<CryptoFormPage> createState() => _CryptoFormPageState();
}

class _CryptoFormPageState extends State<CryptoFormPage> {
  late final nomeController = TextEditingController(
    text: widget.crypto?.nome ?? '',
  );
  late final simboloController = TextEditingController(
    text: widget.crypto?.simbolo ?? '',
  );
  late final precoController = TextEditingController(
    text: widget.crypto?.preco.toString() ?? '',
  );
  late final quantidadeController = TextEditingController(
    text: widget.crypto?.quantidade.toString() ?? '',
  );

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
    final bool isEditing = widget.crypto != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? "Editar Cripto" : "Adicionar Cripto",
          style: GoogleFonts.bebasNeue(fontSize: 28),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTextField(label: "Nome", controller: nomeController),
            CustomTextField(label: "Símbolo", controller: simboloController),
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
              child: Text(isEditing ? "Atualizar" : "Salvar"),
            ),
          ],
        ),
      ),
    );
  }
}
