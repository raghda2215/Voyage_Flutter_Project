import 'package:flutter/material.dart';
import 'meteo-details.page.dart';
import 'package:voyage_test_/menu/drawer.widget.dart';

class MeteoPage extends StatelessWidget {
  final TextEditingController _villeController = TextEditingController();

  void _onGetMeteoDetails(BuildContext context) {
    String ville = _villeController.text;
    if (ville.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MeteoDetailsPage(ville),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Meteo'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titre "Ville" avec icône
            Row(
              children: [
                Icon(Icons.location_city, color: Colors.orange),
                SizedBox(width: 8),
                Text(
                  'Ville',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            // Champ de recherche
            TextField(
              controller: _villeController,
              style: TextStyle(
                  fontSize: 16), // Déplacé à l'extérieur de decoration
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.orange),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.orange),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.orange, width: 2),
                ),
                hintText: 'Chercher une ville...',
                prefixIcon: Icon(Icons.search, color: Colors.orange),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 15, horizontal: 15),
              ),
            ),
            SizedBox(height: 25),
            // Bouton Chercher
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _onGetMeteoDetails(context),
                child: Text(
                  'CHERCHER',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
