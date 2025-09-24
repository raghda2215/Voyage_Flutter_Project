import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GallerieDetailsPage extends StatefulWidget {
  final String keyword;

  GallerieDetailsPage({required this.keyword});

  @override
  _GallerieDetailsPageState createState() => _GallerieDetailsPageState();
}

class _GallerieDetailsPageState extends State<GallerieDetailsPage> {
  int currentPage = 1;
  int size = 10;
  int totalPages = 0;

  ScrollController _scrollController = ScrollController();
  List<dynamic> hits = [];
  var galleryData;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    getGalleryData(widget.keyword);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
              _scrollController.position.maxScrollExtent &&
          currentPage < totalPages &&
          !isLoading) {
        currentPage++;
        getGalleryData(widget.keyword);
      }
    });
  }

  Future<void> getGalleryData(String keyword) async {
    setState(() {
      isLoading = true;
    });

    final url =
        "https://pixabay.com/api/?key=15646595-375eb91b3408e352760ee72c8&q=${keyword}&page=$currentPage&per_page=$size";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      setState(() {
        galleryData = json.decode(response.body);
        hits.addAll(galleryData['hits']);
        totalPages = (galleryData['totalHits'] / size).ceil();
        isLoading = false;
      });
    } else {
      print('Erreur de chargement : ${response.statusCode}');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: (galleryData == null)
            ? Text('Chargement...')
            : (totalPages == 0)
                ? Text('Pas de résultats')
                : Text('${widget.keyword}, Page $currentPage / $totalPages'),
      ),
      body: (galleryData == null)
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              controller: _scrollController,
              itemCount: hits.length + (isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == hits.length) {
                  return Center(child: CircularProgressIndicator());
                }

                final item = hits[index];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Tag orange container
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 5.0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        padding:
                            EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                        child: Center(
                          child: Text(
                            item['tags'] ?? 'Aucun tag',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Image card
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Card(
                        elevation: 4,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.network(
                            item['webformatURL'] ?? '',
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                );
              },
            ),
    );
  }
}
