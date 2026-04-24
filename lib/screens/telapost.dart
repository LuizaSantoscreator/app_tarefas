import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TelaPost extends StatefulWidget {
  const TelaPost({super.key});

  @override
  State<TelaPost> createState() => _TelapostState();
}

class _TelapostState extends State<TelaPost> {
  //❤️❤️❤️❤️❤️
  TextEditingController valorDigitado = TextEditingController();

  void fazerPost() async {
    final respostaServidor = await http.post(
      Uri.parse("https://json-server-ds18.onrender.com/tasks"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"title": valorDigitado.text}),
    );
    if (respostaServidor.statusCode == 201 ||
        respostaServidor.statusCode == 200) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Enviado com sucesso")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Postar tarefa")),
    body: Center(child: Column(
      children: [TextField(controller: valorDigitado,),
      TextButton(onPressed: fazerPost, child: Text("Adicionar tarefa"))
      ],
    ),),
    );
    
  }
}
