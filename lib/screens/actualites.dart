import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/article.dart';
import '../widgets/article_card.dart';


class ActualitesScreen extends StatefulWidget {
  const ActualitesScreen({super.key});

  @override
  State<ActualitesScreen> createState() => _ActualitesScreenState();
}

class _ActualitesScreenState extends State<ActualitesScreen> {
  List<Article> articles = []; // tous les articles reçus de l'API
  List<Article> articlesFiltres = []; // articles affichés après la recherche
  bool chargement = true;
  String erreur = '';

  TextEditingController rechercheController = TextEditingController();

  @override
  void initState() {
    super.initState();
    chargerArticles();
  }

  Future<void> chargerArticles() async {
    setState(() {
      chargement = true;
      erreur = '';
    });

    try {
      final response = await http.get(
        Uri.parse('https://api.spaceflightnewsapi.net/v4/articles/?limit=20'),
      );

      if (response.statusCode == 200) {
        final List items = jsonDecode(response.body)['results'];

        List<Article> liste = [];
        for (int i = 0; i < items.length; i++) {
          liste.add(Article.fromJson(items[i]));
        }

        setState(() {
          articles = liste;
          articlesFiltres = liste;
          chargement = false;
        });
        rechercheController.clear();
      } else {
        setState(() {
          erreur = 'Erreur du serveur (code ${response.statusCode})';
          chargement = false;
        });
      }
    } catch (e) {
      setState(() {
        erreur = 'Impossible de charger les actualités.\nVérifiez votre connexion Internet.';
        chargement = false;
      });
    }
  }


  void rechercher(String texte) {
    List<Article> resultat = [];
    for (int i = 0; i < articles.length; i++) {
      if (articles[i].title.toLowerCase().contains(texte.toLowerCase())) {
        resultat.add(articles[i]);
      }
    }
    setState(() {
      articlesFiltres = resultat;
    });
  }

  @override
  void dispose() {
    rechercheController.dispose();
    super.dispose();
  }


  Widget afficherContenu() {
    if (chargement) {
      return const Center(child: CircularProgressIndicator());
    }

    if (erreur != '') {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off, size: 60, color: Colors.grey),
            const SizedBox(height: 10),
            Text(erreur, textAlign: TextAlign.center),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: chargerArticles,
              child: const Text('Réessayer'),
            ),
          ],
        ),
      );
    }

    if (articlesFiltres.isEmpty) {
      return const Center(child: Text('Aucun article trouvé'));
    }

    return ListView.builder(
      itemCount: articlesFiltres.length,
      itemBuilder: (context, index) {
        return ArticleCard(
          title: articlesFiltres[index].title,
          site: articlesFiltres[index].site,
          date: articlesFiltres[index].date,
          image: articlesFiltres[index].image,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Champ de recherche
        Padding(
          padding: const EdgeInsets.all(10),
          child: TextField(
            controller: rechercheController,
            onChanged: rechercher,
            decoration: const InputDecoration(
              hintText: 'Rechercher...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),

        Expanded(
          child: afficherContenu(),
        ),
      ],
    );
  }
}
