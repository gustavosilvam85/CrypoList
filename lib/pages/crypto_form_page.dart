import 'package:flutter/material.dart';

class CryptoFormPage extends StatefulWidget {
  const CryptoFormPage({super.key});

  @override
  State<CryptoFormPage> createState() => _CryptoFormPageState();
}

class _CryptoFormPageState extends State<CryptoFormPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
  body: Center(
    child: Card(
      elevation: 5,
      margin: EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Nova Cripto"),
            SizedBox(height: 10),
            TextField(decoration: InputDecoration(labelText: "Nome")),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              child: Text("Salvar"),
            )
          ],
        ),
      ),
    ),
  ),
);
  }
}