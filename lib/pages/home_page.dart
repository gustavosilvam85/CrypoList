import 'package:flutter/material.dart';
import '../models/crypto.dart';
import 'crypto_form_page.dart';
import 'details_page.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Crypto> cryptos = [];

  void abrirFormulario() async {
    final novaCrypto = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CryptoFormPage()),
    );

    if (novaCrypto != null) {
      setState(() {
        cryptos.add(novaCrypto);
      });
    }
  }

  void deletar(int index) {
    setState(() {
      cryptos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 3,
        title: Text("CryptoList", style: GoogleFonts.bebasNeue(fontSize: 28)),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: abrirFormulario),
        ],
      ),
      body: ListView.builder(
        itemCount: cryptos.length,
        itemBuilder: (context, index) {
          final crypto = cryptos[index];

          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(
                crypto.nome,
                style: GoogleFonts.poppins(fontSize: 16, color: Colors.black),
              ),
              subtitle: Text(
                crypto.simbolo,
                style: GoogleFonts.bebasNeue(fontSize: 28),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "R\$ ${(crypto.preco * crypto.quantidade).toStringAsFixed(2)}",
                    style: GoogleFonts.bebasNeue(
                      color: Colors.green,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => deletar(index),
                  ),
                ],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsPage(crypto: crypto),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
