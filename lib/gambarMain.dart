import 'package:flutter/material.dart';

void main() {
  runApp(const homePage());
}

class homePage extends StatelessWidget {
  const homePage({super.key});

  @override
  build(context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red[700],
          leading: const Icon(Icons.home),
          title: const Text('flutter demo layout')
        ),
        body: Container(
          margin: const EdgeInsets.all(10.0), //ngatur margin
          child: Column(children: <Widget>[
            Row(children: const <Widget>[
              Icon(Icons.archive),
              Text('Artikel Terbaru', style: TextStyle(fontWeight: FontWeight.bold))
            ]),
            Card(
              child: Column(children: <Widget> [
                Image.network(
                'https://upload.wikimedia.org/wikiipedia/commons/thumb/7/73/Borobudur_Temple.jpg/320px-Borobudur_Temple.jpg'),
                const Text('Candi Borobudur')
              ])
            )
          ])
        )
      )
    );
  }
}
