import 'package:flutter/material.dart';

// Page 1 : Profil de l'astronaute
class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // Image de l'espace
        Image.asset(
          'assets/images/space.jpg',
          height: 180,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        const SizedBox(height: 15),

        // Avatar
        const Center(
          child: CircleAvatar(
            radius: 55,
            backgroundImage: AssetImage('assets/images/avatar.png'),
          ),
        ),
        const SizedBox(height: 10),

        // Nom avec la police personnalisée (.ttf)
        const Center(
          child: Text(
            'Ghita El Mir',
            style: TextStyle(
              fontFamily: 'SpaceFont',
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Center(
          child: Text(
            'Astronaute',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
        const SizedBox(height: 15),

        // Informations dans des Card
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: const [
                Icon(Icons.rocket_launch, color: Colors.teal),
                SizedBox(width: 15),
                Text('Mission : Artemis III'),
              ],
            ),
          ),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: const [
                Icon(Icons.public, color: Colors.teal),
                SizedBox(width: 15),
                Text('Agence : NASA'),
              ],
            ),
          ),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: const [
                Icon(Icons.email, color: Colors.teal),
                SizedBox(width: 15),
                Text('ghita.elmir@spacenews.ma'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
