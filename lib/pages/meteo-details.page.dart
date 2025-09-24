import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class MeteoDetailsPage extends StatefulWidget {
  final String ville;

  MeteoDetailsPage(this.ville);

  @override
  _MeteoDetailsPageState createState() => _MeteoDetailsPageState();
}

class _MeteoDetailsPageState extends State<MeteoDetailsPage> {
  Map<String, dynamic>? meteoData;
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    initializeDateFormatting('fr_FR', null).then((_) {
      getMeteoData(widget.ville);
    });
  }

  Future<void> getMeteoData(String ville) async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final apiKey = '58dde52adce0960189d201d4a8bed7fd';
      final url = Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?q=$ville&appid=$apiKey&units=metric&lang=fr');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('Données reçues: $data');

        setState(() {
          meteoData = data;
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage =
              'Erreur ${response.statusCode}: ${response.reasonPhrase}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Erreur de connexion: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Météo: ${widget.ville}'),
        backgroundColor: Colors.orange,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
              ? Center(child: Text(errorMessage))
              : meteoData == null || meteoData!['list'] == null
                  ? Center(child: Text('Aucune donnée disponible'))
                  : ListView.builder(
                      padding: EdgeInsets.all(8),
                      itemCount: meteoData!['list'].length,
                      itemBuilder: (context, index) {
                        final forecast = meteoData!['list'][index];
                        final date = DateTime.fromMillisecondsSinceEpoch(
                            forecast['dt'] * 1000);
                        final weather = forecast['weather'][0];

                        return Card(
                          margin: EdgeInsets.symmetric(vertical: 8),
                          elevation: 2,
                          color: Colors.orange[50],
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: Colors.orange[100],
                                      child: Image.network(
                                        'https://openweathermap.org/img/wn/${weather['icon']}@2x.png',
                                        width: 40,
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                Icon(Icons.help_outline,
                                                    color: Colors.orange),
                                      ),
                                    ),
                                    SizedBox(width: 16),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          DateFormat('E-dd/MM/yyyy', 'fr_FR')
                                              .format(date),
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          '${DateFormat('HH:mm').format(date)} | ${weather['description']}',
                                          style: TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Text(
                                  '${forecast['main']['temp'].round()}°C',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.orange,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
    );
  }
}
