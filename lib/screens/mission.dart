import 'package:flutter/material.dart';


class MissionScreen extends StatefulWidget {
  const MissionScreen({super.key});

  @override
  State<MissionScreen> createState() => _MissionScreenState();
}

class _MissionScreenState extends State<MissionScreen> {
  // Un TextEditingController pour chaque champ
  TextEditingController distanceController = TextEditingController();
  TextEditingController vitesseController = TextEditingController();
  TextEditingController oxygeneController = TextEditingController();
  TextEditingController reserveController = TextEditingController();

  String heuresTexte = '';
  String joursTexte = '';
  String oxygeneTexte = '';
  String message = '';
  String erreur = '';

  List<String> historique = [];

  void calculer() {
    double? distance = double.tryParse(distanceController.text);
    double? vitesse = double.tryParse(vitesseController.text);
    double? oxygeneParJour = double.tryParse(oxygeneController.text);
    double? reserve = double.tryParse(reserveController.text);


    if (distance == null ||
        vitesse == null ||
        oxygeneParJour == null ||
        reserve == null) {
      setState(() {
        erreur = 'Veuillez remplir tous les champs avec des nombres.';
        message = '';
      });
      return;
    }


    if (distance < 0 || vitesse < 0 || oxygeneParJour < 0 || reserve < 0) {
      setState(() {
        erreur = 'Les valeurs ne doivent pas être négatives.';
        message = '';
      });
      return;
    }


    if (distance == 0 || vitesse == 0) {
      setState(() {
        erreur = 'La distance et la vitesse doivent être supérieures à 0.';
        message = '';
      });
      return;
    }


    double heures = distance / vitesse;
    double jours = heures / 24;
    double oxygene = jours * oxygeneParJour;

    String resultat;
    if (oxygene <= reserve) {
      resultat = 'Mission possible';
    } else {
      resultat = 'Réserve insuffisante';
    }

    setState(() {
      erreur = '';
      heuresTexte = heures.toStringAsFixed(1);
      joursTexte = jours.toStringAsFixed(1);
      oxygeneTexte = oxygene.toStringAsFixed(1);
      message = resultat;


      historique.insert(
        0,
        '$heuresTexte h ; $joursTexte j ; $oxygeneTexte kg : $resultat',
      );
      if (historique.length > 5) {
        historique.removeLast();
      }
    });
  }


  void effacerHistorique() {
    setState(() {
      historique.clear();
    });
  }

  @override
  void dispose() {
    distanceController.dispose();
    vitesseController.dispose();
    oxygeneController.dispose();
    reserveController.dispose();
    super.dispose();
  }

  // Affiche les résultats (ou l'erreur)
  Widget afficherResultat() {
    if (erreur != '') {
      return Text(
        erreur,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.red, fontSize: 15),
      );
    }

    if (message == '') {
      return const Text(
        'Remplissez les champs puis appuyez sur Calculer.',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.grey),
      );
    }

    Color couleur = Colors.green;
    if (message == 'Réserve insuffisante') {
      couleur = Colors.red;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Text('Durée : $heuresTexte heures', style: const TextStyle(fontSize: 16)),
            Text('Durée : $joursTexte jours', style: const TextStyle(fontSize: 16)),
            Text('Oxygène nécessaire : $oxygeneTexte kg',
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: couleur,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        TextField(
          controller: distanceController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Distance (km)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: vitesseController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Vitesse (km/h)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: oxygeneController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Oxygène/jour (kg)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: reserveController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Réserve (kg)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 15),

        ElevatedButton(
          onPressed: calculer,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(15),
          ),
          child: const Text('Calculer', style: TextStyle(fontSize: 16)),
        ),
        const SizedBox(height: 15),

        // Résultats
        afficherResultat(),
        const SizedBox(height: 15),

        // Historique
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Historique',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: effacerHistorique,
              child: const Text('Effacer'),
            ),
          ],
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: historique.length,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                leading: const Icon(Icons.history),
                title: Text(historique[index]),
              ),
            );
          },
        ),
      ],
    );
  }
}
