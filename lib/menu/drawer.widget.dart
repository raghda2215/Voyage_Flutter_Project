// drawer.widget.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppDrawer extends StatelessWidget {
  late SharedPreferences prefs;
  final Function(BuildContext) onDeconnexion;

  AppDrawer({Key? key, required this.onDeconnexion}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.orange,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('images/images.jpeg'),
                ),
                SizedBox(height: 10),
                Text(
                  'Nom Utilisateur',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Accueil'),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              Navigator.pushNamed(
                  context, "/home"); // Navigate to Accueil page if needed
            },
          ),
          ListTile(
            leading: Icon(Icons.wb_sunny),
            title: Text('Météo'),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              Navigator.pushNamed(
                  context, '/meteo'); // Navigate to Météo page if needed
            },
          ),
          ListTile(
            leading: Icon(Icons.image),
            title: Text('Galerie'),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              Navigator.pushNamed(
                  context, '/galerie'); // Navigate to Galerie page if needed
            },
          ),
          ListTile(
            leading: Icon(Icons.map),
            title: Text('Pays'),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              Navigator.pushNamed(
                  context, '/pays'); // Navigate to Pays page if needed
            },
          ),
          ListTile(
            leading: Icon(Icons.contact_mail),
            title: Text('Contact'),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              Navigator.pushNamed(
                  context, '/contact'); // Navigate to Contact page if needed
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Paramètres'),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              Navigator.pushNamed(context,
                  '/parametres'); // Navigate to Paramètres page if needed
            },
          ),
          ListTile(
            leading: Icon(Icons.exit_to_app),
            title: Text('Déconnexion'),
            onTap: () async {
              prefs = await SharedPreferences.getInstance();
              prefs.setBool('connecte', false);
              Navigator.pushNamedAndRemoveUntil(
                  context, '/authentification', (route) => false);
            },
          ),
        ],
      ),
    );
  }
}
