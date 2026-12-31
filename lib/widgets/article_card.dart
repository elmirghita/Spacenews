import 'package:flutter/material.dart';

// Widget paramétrable : on lui donne title, site, date et image
class ArticleCard extends StatelessWidget {
  final String title;
  final String site;
  final String date;
  final String image;

  const ArticleCard({
    super.key,
    required this.title,
    required this.site,
    required this.date,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            // Image de l'article
            SizedBox(
              width: 90,
              height: 90,
              child: Image.network(
                image,
                fit: BoxFit.cover,
                // si l'image ne se charge pas, on affiche une icône
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.image_not_supported, size: 40);
                },
              ),
            ),
            const SizedBox(width: 10),
            // Titre, site et date
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    site,
                    style: const TextStyle(color: Colors.teal),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    date,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
