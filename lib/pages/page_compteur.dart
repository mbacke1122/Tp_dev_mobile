import 'package:flutter/material.dart';

class PageCompteur extends StatefulWidget {
  const PageCompteur({super.key});

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

class _PageCompteurState extends State<PageCompteur> {
  int _compteur = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Page Compteur"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Compteur ", style: TextStyle(fontSize: 18)),
              SizedBox(height: 20),
              Text('$_compteur', style: TextStyle(fontSize: 48)),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        // couleur du bouton
        backgroundColor: Colors.blue,
        tooltip: "Incrémenter le compteur",
        onPressed: () {
          debugPrint("Incrémentation du compteur");
          setState(() {
            _compteur++;
          });
          debugPrint("Compteur : $_compteur");
        },
      ),
    );
  }
}
