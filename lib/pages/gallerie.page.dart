import 'package:flutter/material.dart';
import 'package:voyage_test_/menu/drawer.widget.dart';
import 'package:voyage_test_/pages/gallerie-details.page.dart';

class GaleriePage extends StatefulWidget {
  @override
  _GaleriePageState createState() => _GaleriePageState();
}

class _GaleriePageState extends State<GaleriePage> {
  TextEditingController _searchController = TextEditingController();
  String _searchText = '';

  void _onGetGalerieDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GallerieDetailsPage(keyword: _searchText),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Page Galerie'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Keyword',
                border: OutlineInputBorder(),
              ),
              onChanged: (text) {
                setState(() {
                  _searchText = text;
                });
              },
            ),
            SizedBox(height: 20),
            SizedBox(
              width:
                  double.infinity, // Pour que le bouton prenne toute la largeur
              child: ElevatedButton(
                onPressed: () {
                  _onGetGalerieDetails(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'CHERCHER',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  'Contenu de la galerie ici (la recherche filtrera ce contenu)',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
