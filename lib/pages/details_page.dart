import 'package:flutter/material.dart';
import '../models/crypto.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailsPage extends StatelessWidget {
  final Crypto crypto;

  const DetailsPage({super.key, required this.crypto});

  @override
  Widget build(BuildContext context) {
    final labelStyle = GoogleFonts.bebasNeue(fontSize: 22, color: Colors.black);
    final valueStyle = GoogleFonts.poppins(fontSize: 16, color: Colors.black);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          crypto.nome,
          style: GoogleFonts.bebasNeue(fontSize: 28, color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nome:", style: labelStyle),
            Text(crypto.nome, style: valueStyle),
            const SizedBox(height: 8),
            Text("Símbolo:", style: labelStyle),
            Text(crypto.simbolo, style: valueStyle),
            const SizedBox(height: 8),
            Text("Preço:", style: labelStyle),
            Text("R\$ ${crypto.preco.toStringAsFixed(2)}", style: valueStyle),
            const SizedBox(height: 8),
            Text("Quantidade:", style: labelStyle),
            Text(crypto.quantidade.toString(), style: valueStyle),
          ],
        ),
      ),
    );
  }
}