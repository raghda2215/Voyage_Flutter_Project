import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voyage_test_/pages/authentification.page.dart';
import 'package:voyage_test_/pages/home.page.dart';
import 'package:voyage_test_/pages/inscription.page.dart';
import 'package:voyage_test_/pages/meteo.page.dart';

import 'package:voyage_test_/pages/pays.page.dart';
import 'package:voyage_test_/pages/gallerie.page.dart';
import 'package:voyage_test_/pages/contact.page.dart';
import 'package:voyage_test_/pages/parametres.page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await initializeDateFormatting('fr_FR', null);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final routes = {
    '/home': (context) => HomePage(),
    '/inscription': (context) => InscriptionPage(),
    '/authentification': (context) => AuthentificationPage(),
    '/meteo': (context) => MeteoPage(),
    '/galerie': (context) => GaleriePage(),
    '/pays': (context) => PaysPage(),
    '/contact': (context) => ContactPage(),
    '/parametres': (context) => ParametresPage(),
  };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: routes,
      debugShowCheckedModeBanner: false,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return HomePageWithDrawer();
          }
          return InscriptionPage();
        },
      ),
    );
  }
}

class HomePageWithDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Page Home'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage('URL_DE_VOTRE_IMAGE'),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Nom d\'utilisateur',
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
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/home');
              },
            ),
            ListTile(
              leading: Icon(Icons.person_add),
              title: Text('Inscription'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/inscription');
              },
            ),
            ListTile(
              leading: Icon(Icons.login),
              title: Text('Authentification'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/authentification');
              },
            ),
            ListTile(
              leading: Icon(Icons.wb_sunny), // Example icon for Météo
              title: Text('Météo'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/meteo');
              },
            ),
            ListTile(
              leading: Icon(Icons.image), // Example icon for Galerie
              title: Text('Galerie'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/galerie');
              },
            ),
            ListTile(
              leading: Icon(Icons.map), // Example icon for Pays
              title: Text('Pays'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/pays');
              },
            ),
            ListTile(
              leading: Icon(Icons.contact_mail),
              title: Text('Contact'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/contact');
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Paramètres'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/parametres');
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Text('Contenu de la page d\'accueil'),
      ),
    );
  }
}
