import 'package:flutter/material.dart';

class PageParametre extends StatelessWidget {
  const PageParametre({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Page Paramètre")),
      body:  Center(child:
       Text("Bienvenue sur la page de paramètres")
      ),
    );
  }
}