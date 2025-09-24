import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:voyage_test_/menu/drawer.widget.dart';

class HomePage extends StatelessWidget {
  final User? user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Page Home"),
        backgroundColor: Colors.orange,
      ),
      drawer: AppDrawer(
        onDeconnexion: _ondeconextion,
      ),
      body: Column(
        children: [
          if (user != null)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Utilisateur: ${user!.email}",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          Expanded(
            child: Center(
              child: Wrap(
                spacing: 20.0,
                runSpacing: 20.0,
                children: <Widget>[
                  _buildImageButton(
                    context: context,
                    imagePath: 'images/meteo.jpeg',
                    routeName: '/meteo',
                  ),
                  _buildImageButton(
                    context: context,
                    imagePath: 'images/gallerie.jpeg',
                    routeName: '/galerie',
                  ),
                  _buildImageButton(
                    context: context,
                    imagePath: 'images/pays.jpeg',
                    routeName: '/pays',
                  ),
                  _buildImageButton(
                    context: context,
                    imagePath: 'images/contact.jpeg',
                    routeName: '/contact',
                  ),
                  _buildImageButton(
                    context: context,
                    imagePath: 'images/parametres.jpeg',
                    routeName: '/parametres',
                  ),
                  _buildImageButton(
                    context: context,
                    imagePath: 'images/deconnexion.jpeg',
                    routeName:
                        '', // pas besoin de route, géré dans _ondeconextion
                    isLogout: true,
                    onTap: () => _ondeconextion(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageButton({
    required BuildContext context,
    required String imagePath,
    required String routeName,
    bool isLogout = false,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap ??
          () {
            Navigator.pushNamed(context, routeName);
          },
      child: Container(
        height: 100.0,
        width: 100.0,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Future<void> _ondeconextion(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/inscription',
      (route) => false,
    );
  }
}
