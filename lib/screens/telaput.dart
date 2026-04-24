import 'dart:convert';
 
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
 
 
class TelaPut extends StatefulWidget {
  const TelaPut({super.key});
 
  @override
  State<TelaPut> createState() => _TelaPutState();
}
 
class _TelaPutState extends State<TelaPut> {
 
  List listaApi = []; // lista que armazena os dados da API
  List controladores = [];  // lista que armazena todos os controladores
 
  @override
  void initState(){
    super.initState();
    fazerGet();
 
  }
 
  void fazerGet() async{
    final respostaServidor = await http.get(Uri.parse("https://json-server-ds18.onrender.com/tasks"));
    if(respostaServidor.statusCode == 200){
      final dados = jsonDecode(respostaServidor.body);
      setState(() {
        listaApi = dados;
        for(final item in listaApi){
          controladores.add(TextEditingController());
        }
      });
    }
  }
 
  void fazerPut(final id, final index) async{ // id do item e index da listacontroladores para o valor novo
    final respostaServidor = await http.patch(Uri.parse("https://json-server-ds18.onrender.com/tasks$id"),
    headers: {"Content-type":"application/json"},
    body: jsonEncode({
      "title": controladores[index].text
    }));
 
    if(respostaServidor.statusCode == 200){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Dado alterado com sucesso.")));
    }
    fazerGet();
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tela Put/Patch"),),
      body: ListView(
        children: [
          for(final item in listaApi)
          Card(
            child: ListTile(
              title: Text(item["title"]),
              subtitle: TextField(
                controller: controladores[listaApi.indexOf(item)],
              ),
              trailing: GestureDetector(
                onTap: () => fazerPut(item["id"], listaApi.indexOf(item)),
                child: Icon(Icons.edit),
              ),
            ),
          )
        ],
      ),
    );
  }
}