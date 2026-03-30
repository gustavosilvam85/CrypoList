import 'package:flutter/material.dart';
import '../models/crypto.dart';
import 'crypto_form_page.dart';
import 'details_page.dart';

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
        title: Text("CryptoList"),
        actions: [
          IconButton(icon: Icon(Icons.add), onPressed: abrirFormulario),
        ],
      ),
      body: ListView.builder(
        itemCount: cryptos.length,
        itemBuilder: (context, index) {
          final crypto = cryptos[index];

          return Card(
            margin: EdgeInsets.all(8),
            child: ListTile(
              title: Text(crypto.nome),
              subtitle: Text(crypto.simbolo),
              trailing: IconButton(
                icon: Icon(Icons.delete),
                onPressed: () => deletar(index),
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
