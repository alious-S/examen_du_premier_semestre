import 'etudiant.dart';

class GestionEtudiants {
  List<Etudiant> listeEtudiants = [
    Etudiant(
      numero: 1,
      nom: 'Diallo',
      prenom: 'Moussa',
      classe: '1A',
      note: 8.5,
    ),
    Etudiant(numero: 2, nom: 'Sow', prenom: 'Awa', classe: '1B', note: 12.0),
    Etudiant(
      numero: 3,
      nom: 'Traore',
      prenom: 'Ibrahim',
      classe: '2A',
      note: 15.5,
    ),
    Etudiant(
      numero: 4,
      nom: 'Coulibaly',
      prenom: 'Fatou',
      classe: '2B',
      note: 9.0,
    ),
    Etudiant(
      numero: 5,
      nom: 'Konate',
      prenom: 'Nafissatou',
      classe: '3A',
      note: 14.0,
    ),
  ];

  void ajouterEtudiant(Etudiant e) {
    listeEtudiants.add(e);
  }

  void supprimerEtudiant(int numero) {
    listeEtudiants.removeWhere((e) => e.numero == numero);
  }

  void modifierEtudiant(int numero, Etudiant nouveau) {
    for (int i = 0; i < listeEtudiants.length; i++) {
      if (listeEtudiants[i].numero == numero) {
        listeEtudiants[i] = nouveau;
      }
    }
  }

  double moyenneClasse() {
    double somme = 0;
    for (var e in listeEtudiants) {
      somme += e.note;
    }
    return listeEtudiants.isEmpty ? 0 : somme / listeEtudiants.length;
  }

  double meilleureNote() {
    double max = 0;
    for (var e in listeEtudiants) {
      if (e.note > max) {
        max = e.note;
      }
    }
    return max;
  }

  double plusFaibleNote() {
    if (listeEtudiants.isEmpty) return 0;
    double min = listeEtudiants[0].note;
    for (var e in listeEtudiants) {
      if (e.note < min) {
        min = e.note;
      }
    }
    return min;
  }

  int nombreAdmis() {
    int cpt = 0;
    for (var e in listeEtudiants) {
      if (e.note >= 10) cpt++;
    }
    return cpt;
  }

  int nombreAjournes() {
    int cpt = 0;
    for (var e in listeEtudiants) {
      if (e.note < 10) cpt++;
    }
    return cpt;
  }

  Etudiant? rechercherParNumero(int numero) {
    for (var e in listeEtudiants) {
      if (e.numero == numero) return e;
    }
    return null;
  }

  List<Etudiant> rechercherParNom(String nom) {
    return listeEtudiants
        .where((e) => e.nom.toLowerCase() == nom.toLowerCase())
        .toList();
  }
}
