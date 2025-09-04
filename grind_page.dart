import 'package:appteste/app_drawer.dart';
import 'package:appteste/cliente.dart';
import 'package:flutter/material.dart';

class GridPage extends StatefulWidget {
  const GridPage({super.key});

  @override
  State<GridPage> createState() => _HomePageState();
}

class _HomePageState extends State<GridPage> {
  final clientes = [
    Cliente('daniel', 18),
    Cliente('agnes', 5),
    Cliente('joka', 7),
    Cliente('helena', 18),
    Cliente('juju', 18),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cliente')),
      drawer: app_drawer(),
      body: GridView.builder(
        itemCount: clientes.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemBuilder: (__, int index) => Card(
          child: ListTile(
            title: Text(clientes[index].nome),
            leading: Text(clientes[index].idade.toString()),
            trailing: IconButton(
              onPressed: () {
                setState(() {
                  clientes[index].aniversario();
                });
              },
              icon: Icon(Icons.add),
            ),
          ),
        ),
      ),
    );
  }
}