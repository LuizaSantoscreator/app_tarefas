import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TelaDelete extends StatefulWidget {
  const TelaDelete({super.key});

  @override
  State<TelaDelete> createState() => _TelaDeleteState();
}

class _TelaDeleteState extends State<TelaDelete> {
  List listaApi = [];

  @override
  void initState() {
    super.initState();
    fazerGet();
  }

  void fazerGet() async {
    final respostaServidor = await http.get(
      Uri.parse("https://json-server-ds18.onrender.com/tasks"),
    );
    if (respostaServidor.statusCode == 200) ;
    final dados = jsonDecode(respostaServidor.body);
    setState(() {
      listaApi = dados;
    });
  }

  void fazerDelete(final id) async {
    final respostaServidor = await http.delete(
      Uri.parse("https://json-server-ds18.onrender.com/tasks/$id"),
    );
    if (respostaServidor.statusCode == 200) {
      fazerGet();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Deletado com sucesso")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Tela Delete")),
    body: ListView(
      children: [
        for(final item in listaApi)
        Card(
          child: ListTile(
            leading: Text(item["title"]),
            trailing: GestureDetector(
              onTap: () => fazerDelete(item["id"]),
              child: Icon(Icons.delete),
            ),
          ),
        )
      ],
    )
    );
  }
}
