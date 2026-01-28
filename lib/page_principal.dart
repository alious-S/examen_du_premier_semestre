import 'package:flutter/material.dart';
import 'etudiant.dart';
import 'gestion_etudiant.dart';

class PagePrincipale extends StatefulWidget {
  const PagePrincipale({super.key});

  @override
  State<PagePrincipale> createState() => _PagePrincipaleState();
}

class _PagePrincipaleState extends State<PagePrincipale> {
  final gestion = GestionEtudiants();

  final numeroCtrl = TextEditingController();
  final nomCtrl = TextEditingController();
  final prenomCtrl = TextEditingController();
  final classeCtrl = TextEditingController();
  final noteCtrl = TextEditingController();

  bool modification = false;
  int? numeroEnCours;

  void viderChamps() {
    numeroCtrl.clear();
    nomCtrl.clear();
    prenomCtrl.clear();
    classeCtrl.clear();
    noteCtrl.clear();
  }

  Etudiant? lireEtudiant() {
    final numero = int.tryParse(numeroCtrl.text);
    final note = double.tryParse(noteCtrl.text);

    if (numero == null ||
        note == null ||
        nomCtrl.text.isEmpty ||
        prenomCtrl.text.isEmpty ||
        classeCtrl.text.isEmpty) {
      return null;
    }

    return Etudiant(
      numero: numero,
      nom: nomCtrl.text,
      prenom: prenomCtrl.text,
      classe: classeCtrl.text,
      note: note,
    );
  }

  void ajouterOuModifier() {
    final etudiant = lireEtudiant();
    if (etudiant == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Champs invalides")),
      );
      return;
    }

    setState(() {
      if (modification) {
        gestion.modifierEtudiant(numeroEnCours!, etudiant);
        modification = false;
        numeroEnCours = null;
      } else {
        gestion.ajouterEtudiant(etudiant);
      }
      viderChamps();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gestion des étudiants")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: gestion.listeEtudiants.length,
              itemBuilder: (context, i) {
                final e = gestion.listeEtudiants[i];
                return ListTile(
                  title: Text("${e.nom} ${e.prenom}"),
                  subtitle: Text("Note: ${e.note} | Classe: ${e.classe}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          setState(() {
                            numeroCtrl.text = e.numero.toString();
                            nomCtrl.text = e.nom;
                            prenomCtrl.text = e.prenom;
                            classeCtrl.text = e.classe;
                            noteCtrl.text = e.note.toString();
                            modification = true;
                            numeroEnCours = e.numero;
                          });
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          setState(() {
                            gestion.supprimerEtudiant(e.numero);
                          });
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(controller: numeroCtrl, decoration: const InputDecoration(labelText: "Numéro")),
                TextField(controller: nomCtrl, decoration: const InputDecoration(labelText: "Nom")),
                TextField(controller: prenomCtrl, decoration: const InputDecoration(labelText: "Prénom")),
                TextField(controller: classeCtrl, decoration: const InputDecoration(labelText: "Classe")),
                TextField(
                  controller: noteCtrl,
                  decoration: const InputDecoration(labelText: "Note"),
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: ajouterOuModifier,
                  child: Text(modification ? "Modifier" : "Ajouter"),
                ),

                const SizedBox(height: 8),
                Text("Moyenne : ${gestion.moyenneClasse()}"),
                Text("Meilleure note : ${gestion.meilleureNote()}"),
                Text("Plus faible note : ${gestion.plusFaibleNote()}"),
                Text("Admis : ${gestion.nombreAdmis()}"),
                Text("Ajournés : ${gestion.nombreAjournes()}"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
