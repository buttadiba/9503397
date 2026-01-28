import 'package:flutter/material.dart';
import 'Etudiant.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<Etudiant> T = [
    Etudiant(
      matricule: "2023001",
      nom: "Adiba",
      prenom: "noor",
      classe: "3II",
      note: 17.5,
    ),
    Etudiant(
      matricule: "205678",
      nom: "sow",
      prenom: "Mamadou",
      classe: "3GLT",
      note: 12.0,
    ),
    Etudiant(
      matricule: "987603",
      nom: "TOURE",
      prenom: "Fatoumata",
      classe: "3FMB",
      note: 18.0,
    ),
    Etudiant(
      matricule: "204563",
      nom: "TOURE",
      prenom: "Fatoumata",
      classe: "3MI",
      note: 18.0,
    ),
    

  ];

  final controllermatricule = TextEditingController();
  final controllerNom = TextEditingController();
  final controllerPrenom = TextEditingController();
  final controllerClasse = TextEditingController();
  final controllerNote = TextEditingController();
  int? etudiantModifier;

  bool afficherListe = true;
  double calculerMoyenne() {
    if (T.isEmpty) return 0;
    double somme = 0;
    for (var e in T) {
      somme += e.note;
    }
    return somme / T.length;
  }
  double meilleureNote() {
    if (T.isEmpty) return 0;

    double max = T[0].note;

    for (int i = 1; i < T.length; i++) {
      if (T[i].note > max) {
        max = T[i].note;
      }
    }
    
    return max;

    
  }
  double faibleNote() {
  if (T.isEmpty) return 0;

  double min = T[0].note;

  for (int i = 1; i < T.length; i++) {
    if (T[i].note < min) {
      min = T[i].note;
    }
  }


  return min;
}
int nombreAdmis() {
  int compteur = 0;

  for (int i = 0; i < T.length; i++) {
    if (T[i].note >= 10) {
      compteur++;
    }
  }
  return compteur;
}
int nombreAjourner() {
  int compteur = 0;

  for (int i = 0; i < T.length; i++) {
    if (T[i].note < 10) {
      compteur++;
    }
  }
  return compteur;
}


  void ajouterOuModifier() {
    if (controllermatricule.text.isEmpty ||
        controllerNom.text.isEmpty ||
        controllerPrenom.text.isEmpty ||
        controllerClasse.text.isEmpty ||
        controllerNote.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les chanps")),
      );
      return;
    }

    if (etudiantModifier == null) {
      T.add(
        Etudiant(
          matricule: controllermatricule.text,
          nom: controllerNom.text,
          prenom: controllerPrenom.text,
          classe: controllerClasse.text,
          note: double.parse(controllerNote.text),
        ),
      );
    } else {
      T[etudiantModifier!] = Etudiant(
        matricule: controllermatricule.text,
        nom: controllerNom.text,
        prenom: controllerPrenom.text,
        classe: controllerClasse.text,
        note: double.parse(controllerNote.text),
      );
      etudiantModifier = null;
    }

    controllermatricule.clear();
    controllerNom.clear();
    controllerPrenom.clear();

    controllerClasse.clear();
    controllerNote.clear();

    afficherListe = true;

    setState(() {});
  }
  void supprimer(int index) {
    T.removeAt(index);

    setState(() {});
  }

  void modifier(int index) {
    Etudiant e = T[index];
    controllermatricule.text = e.matricule;
    controllerNom.text = e.nom;
    controllerPrenom.text = e.prenom;

    controllerClasse.text = e.classe;
    controllerNote.text = e.note.toString();

    etudiantModifier = index;
    afficherListe = false;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      backgroundColor: const Color.fromARGB(255, 173, 154, 154),
      appBar: AppBar(
        title: const Text("Gestion des ettudiants",
        style: TextStyle(
          color: Color.fromARGB(255, 23, 23, 23),

          fontWeight: FontWeight.bold,
          fontSize: 24
          ),
        ),
        
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {

              afficherListe = !afficherListe;
              setState(() {});
            },
          )
        ],
      ),

      body: afficherListe ? afficherListView() : afficherFormulaire(),
    );
  }


  Widget afficherFormulaire() {
    return Padding(
      padding: const EdgeInsets.all(12),


      child: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              "Nouvel etudinat",

              style: TextStyle(
                fontSize: 20, 
                fontWeight: FontWeight.bold),
            ),


            TextField(
              controller: controllermatricule,
              decoration: const InputDecoration(labelText: "Matricule"),
            ),
            TextField(
              controller: controllerNom,
              decoration: const InputDecoration(labelText: "Nom"),
            ),
            TextField(
              controller: controllerPrenom,

              decoration: const InputDecoration(labelText: "Prénom"),
            ),
            TextField(


              controller: controllerClasse,
              decoration: const InputDecoration(labelText: "Classe"),
            ),
            TextField(
              controller: controllerNote,
              keyboardType: TextInputType.number,


              decoration: const InputDecoration(labelText: "Note / 20"),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: ajouterOuModifier,
              child: Text(
                etudiantModifier == null ? "Ajouter étudiant": "Modifier étudiant",
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget afficherListView() {
    return Column(
      children: [
        const SizedBox(height: 10),

        Text(
          "Moyenne de la classe : ${calculerMoyenne().toStringAsFixed(2)} / 20",
          style: const TextStyle(
            color: Color.fromARGB(255, 161, 97, 2),

              fontSize: 18,
               fontWeight: FontWeight.bold),
        ),

        Text(
          "Meilleure note : ${meilleureNote().toStringAsFixed(2)} / 20",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,

            color: Color.fromARGB(255, 5, 230, 13),
          ),
        ),

        Text(
          "Faile note : ${faibleNote().toStringAsFixed(2)} / 20",

          style: const TextStyle(
            fontSize: 18,

            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
        Text(
          "Nombre d’admis : ${nombreAdmis()}",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,


            color: Color.fromARGB(255, 240, 240, 241),
          ),
        ),
        Text(
          "Nombre d’ajourner : ${nombreAjourner()}",
          style: const TextStyle(
            fontSize: 18,


            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 242, 243, 244),
          ),
        ),


        const Divider(),

        Expanded(
          child: ListView.builder(
            itemCount: T.length,
            itemBuilder: (context, index) {


              final e = T[index];

              return Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(


                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => modifier(index),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => supprimer(index),
                      ),
                    ],
                  ),


                  title: Text("${e.nom} ${e.prenom}"),
                  subtitle: Text(
                    "Matricule: ${e.matricule}\nClase: ${e.classe}\nNote: ${e.note}",
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
