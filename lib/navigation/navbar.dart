import 'package:app_tarefas/screens/local.dart';
import 'package:app_tarefas/screens/teladelete.dart';
import 'package:app_tarefas/screens/telaget.dart';
import 'package:app_tarefas/screens/telapost.dart';
import 'package:app_tarefas/screens/telaput.dart';
import 'package:flutter/material.dart';


class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavbarState();
}

class _NavbarState extends State<NavBar> {
  //fazer a lógica aqui
  int indexAtual = 0;

  List pages = [Telaget(), TelaDelete(), TelaPost(), TelaPut(), TelaLocal()];

  void mudarIndex(int novoIndex) {
    setState(() {
      indexAtual = novoIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages.elementAt(indexAtual),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, //permite ter mais de 3 itens na
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.get_app), label: "Get"),
          BottomNavigationBarItem(icon: Icon(Icons.delete), label: "Delete"),
          BottomNavigationBarItem(icon: Icon(Icons.post_add), label: "Post"),
          BottomNavigationBarItem(icon: Icon(Icons.edit), label: "Put"),
          BottomNavigationBarItem(icon: Icon(Icons.local_activity), label: "Local"),
        ],
        currentIndex: indexAtual,
        onTap: mudarIndex,
      ),
    );
  }
}
