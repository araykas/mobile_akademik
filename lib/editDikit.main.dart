import 'package:flutter/material.dart';

void main() {
  runApp(homePage());
}

class homePage extends StatelessWidget {
  const homePage({super.key});

  @override
  build(context) {
    return MaterialApp(
      home: Scaffold(
        appBar:AppBar(
          backgroundColor:Colors.red[700],
          leading: Icon(Icons.home),
          title: Text('Home Page')
        ),
      )
    );
  }
}