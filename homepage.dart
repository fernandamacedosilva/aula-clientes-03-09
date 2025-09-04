import 'package:appteste/cliente.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final clientes =[
    Cliente('daniel', 18),
    Cliente('agnes',8),
    Cliente('joka',19),
    Cliente('helena', 8),
    Cliente('juju', 2),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('cliente')),
      body: ListView.builder(
        itemCount: clientes.length,
        itemBuilder: (_, int index) => Card(
          child: ListTile(
            title: Text(clientes[index].nome),
            leading: Text(clientes[index].idade.toString()),
            trailing: IconButton(
              onPressed: (){
              setState((){
                clientes[index].aniversario();

              });
  },
               icon:Icon(Icons.add),
            
            ),
          )
        ),
      )
    );

  }
}