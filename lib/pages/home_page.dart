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
      MaterialPageRoute(builder: (context) => const CryptoFormPage()),
    );

    if (novaCrypto != null) {
      setState(() {
        cryptos.add(novaCrypto);
      });
    }
  }

  void editar(int index) async {
    final cryptoEditada = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CryptoFormPage(crypto: cryptos[index]),
      ),
    );

    if (cryptoEditada != null) {
      setState(() {
        cryptos[index] = cryptoEditada;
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
        scrolledUnderElevation: 6,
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
              title: Text(crypto.nome),
              subtitle: Text(
                crypto.simbolo,
                style: GoogleFonts.bebasNeue(fontSize: 28),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      "R\$ ${(crypto.preco * crypto.quantidade).toStringAsFixed(2)}",
                      style: GoogleFonts.bebasNeue(
                        fontSize: 28,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => editar(index),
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
