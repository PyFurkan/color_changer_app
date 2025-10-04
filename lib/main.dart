import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Color Changer App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var backgroundColor = Colors.white;
  var appBarBackgroundColor = Colors.black;

  List<Color> colors = [Colors.red, Colors.deepPurple, Colors.blue, Colors.yellow];
  List<Color> appBarColors = [Colors.black38, Colors.pinkAccent, Colors.teal, Colors.lightBlue];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarBackgroundColor,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              child: Text("Background Rengi Değiştir"),
              onPressed: (){
                setState(() {
                  backgroundColor = colors[Random().nextInt(colors.length)];
                });
              },
            ),
            ElevatedButton(
              child: Text("AppBar Rengi Değiştir"),
              onPressed: (){
                setState(() {
                  appBarBackgroundColor = appBarColors[Random().nextInt(appBarColors.length)];
                });
              },
            ),
          ],
        ),
      ),
      backgroundColor: backgroundColor,
    );
  }
}
