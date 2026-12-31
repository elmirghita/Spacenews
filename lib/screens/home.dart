import 'package:flutter/material.dart';
import '../widgets/drawer.dart';
import 'actualites.dart';
import 'mission.dart';
import 'profil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0; // page active

  List<Widget> pages = const [
    ProfilScreen(),
    ActualitesScreen(),
    MissionScreen(),
  ];


  void changerPage(int nouvelIndex) {
    setState(() {
      index = nouvelIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SpaceNews'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      drawer: AppDrawer(currentIndex: index, onSelect: changerPage),
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: changerPage,
        selectedItemColor: Colors.teal,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: 'Actualités',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.rocket_launch),
            label: 'Mission',
          ),
        ],
      ),
    );
  }
}
