// Modèle Article : représente une actualité reçue de l'API

class Article {
  String title;
  String site;
  String date;
  String image;

  // Constructeur normal
  Article({
    required this.title,
    required this.site,
    required this.date,
    required this.image,
  });

  // Constructeur fromJson : transforme un objet JSON en Article
  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'].toString(),
      site: json['news_site'].toString(),
      // on garde seulement AAAA-MM-JJ
      date: (json['published_at'] as String).substring(0, 10),
      image: json['image_url'].toString(),
    );
  }
}
