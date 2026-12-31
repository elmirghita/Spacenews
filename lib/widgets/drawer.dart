import 'package:flutter/material.dart';

// Menu latéral séparé : il reçoit la page active et une fonction pour changer de page
class AppDrawer extends StatelessWidget {
  final int currentIndex;
  final Function(int) onSelect;

  const AppDrawer({
    super.key,
    required this.currentIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // En-tête avec avatar, nom et email
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: Colors.teal),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage('assets/images/avatar.png'),
            ),
            accountName: Text(
              'Ghita El Mir',
              style: TextStyle(fontFamily: 'SpaceFont', fontSize: 18),
            ),
            accountEmail: Text('ghita.elmir@spacenews.ma'),
          ),

          // Page 1 : Profil
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profil'),
            selected: currentIndex == 0,
            onTap: () {
              Navigator.pop(context); // ferme le Drawer
              onSelect(0); // affiche la page 1
            },
          ),

          // Page 2 : Actualités
          ListTile(
            leading: const Icon(Icons.article),
            title: const Text('Actualités'),
            selected: currentIndex == 1,
            onTap: () {
              Navigator.pop(context);
              onSelect(1);
            },
          ),

          // Page 3 : Mission
          ListTile(
            leading: const Icon(Icons.rocket_launch),
            title: const Text('Mission'),
            selected: currentIndex == 2,
            onTap: () {
              Navigator.pop(context);
              onSelect(2);
            },
          ),

          const Divider(),

          // À propos
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('À propos'),
            onTap: () {
              Navigator.pop(context);
              showAboutDialog(
                context: context,
                applicationName: 'SpaceNews',
                applicationVersion: '1.0',
                children: const [
                  Text('Réalisé par : EL MIR Ghita'),
                  Text('Matricule : 20233077'),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
