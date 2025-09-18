import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Widget Column"),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: Container(
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            buildBox("Box1", Colors.greenAccent),
            buildBox("Box2", Colors.orangeAccent),
            buildBox("Box3", Colors.redAccent),
            buildBox("Box4", Colors.blueAccent),
          ],
        ),
      ),
    );
  }

  //Cette méthode permet de créer une boite d’une certaine couleur et contenant un texte
  Widget buildBox(_text, _color) {
    return Container(
      height: 100,
      width: 100,
      color: _color,
      alignment: Alignment.center,
      child: Text(_text, style: TextStyle(fontSize: 25)),
    );
  }
}
