import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.search),
        actions: [
          IconButton(
            color: Colors.white,
            onPressed: () {
              // Toutes les actions d'une bouton
              debugPrint("Navigation vers la page de profil");
              Navigator.pushNamed(context, '/page-profil');
            },
            icon: Icon(Icons.person, color: Colors.white),
            tooltip: "Voir la page de profil",
          ),
          IconButton(
            color: Colors.white,
            onPressed: () {
              // Toutes les actions d'une bouton
              debugPrint("Navigation vers la page de paramètres");
              Navigator.pushNamed(context, '/page-parametre');
            },
            icon: Icon(Icons.settings, color: Colors.white),
            tooltip: "Voir la page de paramètres",
          ),
          IconButton(
            color: Colors.white,
            onPressed: () {
              // Toutes les actions d'une bouton
              debugPrint("Navigation vers la page du compteur");
              Navigator.pushNamed(context, '/page-compteur');
            },
            icon: Icon(Icons.add, color: Colors.white),

            tooltip: "Voir la page du compteur",
          ),
        ],
        title: const Text("Accueil"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Bienvenue sur la page d'accueil"),
              SizedBox(height: 20, width: 20),
              Text(
                "Ceci est un exemple de page d'accueil pour l'application Flutter.",
              ),
              Image.asset(
                'assets/images/logo-ESMT.jpg',
                width: 400,
                height: 400,
              ),
              Container(
                height: 800,
                width: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue, width: 2),
                  color: const Color.fromARGB(255, 35, 107, 165),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Container(
                height: 800,
                width: 200,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color.fromARGB(255, 141, 169, 31),
                    width: 2,
                  ),
                  // color #D97706
                  color: const Color.fromARGB(255, 217, 119, 6),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              // Ajouter une image locale
              Image.asset(
                'assets/images/annonce.jpg',
                width: 400,
                height: 800,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
