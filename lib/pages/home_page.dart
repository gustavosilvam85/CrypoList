import 'package:cryptolist/pages/crypto_form_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:  AppBar(
        title: Text("Criptomoedas"),
        backgroundColor: Colors.white,
        actions: [
          IconButton(onPressed: () {
            Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => CryptoFormPage(),
                  ),
          );
          }, icon: Icon(Icons.add_circle_outline, color: Colors.black,),)
        ],
      ),
    );
}
}