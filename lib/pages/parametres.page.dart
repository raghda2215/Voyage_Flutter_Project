import 'package:flutter/material.dart';
import 'package:voyage_test_/menu/drawer.widget.dart';

class ParametresPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contact'),
      ),
      body: Center(
        child: Text(
          'Page de Contact',
          style: TextStyle(fontSize: 20.0),
        ),
      ),
    );
  }
}
