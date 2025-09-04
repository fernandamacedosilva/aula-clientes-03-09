import 'package:appteste/grind_page.dart';
import 'package:flutter/material.dart';

import 'homepage.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
      ),

      routes: {
        '/': (context) => Homepage(),
        '/grid': (context) => GridPage(), //
      },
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
  int numero = 0;
  Color cores = Colors.white;
  TextEditingController editor = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Titulo', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            Text('MENU'),
            ElevatedButton(onPressed: () {}, child: Text('botão')),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Meu primeiro texto', style: TextStyle(fontSize: 33.5)),
            Text('segundo texto'),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  cores = Colors.purpleAccent;
                });
              },
              icon: Icon(Icons.key),
              label: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Text('botão'),
              ),
            ),
            Container(
              height: 45,
              width: 45,
              color: cores,
              child: Center(child: Text('CAIXA')),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: 200,
              child: TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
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