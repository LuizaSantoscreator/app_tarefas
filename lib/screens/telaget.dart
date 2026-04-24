import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Telaget extends StatefulWidget {
  const Telaget({super.key});

  @override
  State<Telaget> createState() => _TelagetState();
}

class _TelagetState extends State<Telaget> {
  String resultado = "";

  void fazerGet() async {
    final respostaSevidor = await http.get(
      Uri.parse("https://json-server-ds18.onrender.com/tasks"),
    );

    if (respostaSevidor.statusCode == 200) {
      final dados = jsonDecode(respostaSevidor.body);

      setState(() {
        resultado = dados[0]["title"];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Tela Get")),
    body: Center(
      child: Column(
        children: [
          Text(resultado),
          TextButton(onPressed: fazerGet, child: Text("Fazer Get"))
        ],
      ),
    ),
    );
  }
}
