import 'package:flutter/material.dart';

class Page404 extends StatelessWidget {
  const Page404({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Page 404"),
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(255, 220, 138, 5),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0x00D97706), width: 2),
            color: const Color.fromARGB(236, 220, 138, 5),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 22,
            children: [
              Text(
                "Erreur 404 : Page non trouvée",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Text(
                "La page que vous recherchez n'existe pas ou a été déplacée.\n Veuillez vérifier l'URL ou revenir à la page d'accueil.",
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/page-accueil');
                },
                child: Text("Retour à l'accueil"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
