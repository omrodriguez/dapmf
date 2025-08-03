import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});

final List<String> albumes = 
    <String>["The dark side of the moon", "Pet Sounds", "Ok Computer", "Thriller", "Nevermind"];
final List<String> cantante = 
    <String>["Pink Floyd", "The Beach Boys", "Radiohead", "Michael Jackson", "Nirvana"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Ejemplo de RefreshIndicator"),
      ),
      body: RefreshIndicator(
        color: Colors.amber.shade100,
        backgroundColor: Colors.deepOrange,
        strokeWidth: 5.0,
        displacement: 500.0,
        onRefresh: () async {
          return Future<void>.delayed(const Duration(seconds: 3));
        },
        child: ListView(
          padding: const EdgeInsets.all(10),
          children: ListTile.divideTiles(context: context, 
                    tiles: crearLista(), color:Colors.amber).toList(),
          ),),);}

  List<Widget> crearLista() {
    final lista = <Widget>[];
    for(int i = 0; i < albumes.length; i++ ){
      lista.add(
        ListTile(
          leading: const Icon(Icons.album),
          title: Text(albumes[i]),
          subtitle: Text(cantante[i]),
          trailing: const Icon(Icons.arrow_forward),
          textColor: Colors.white,
          tileColor: Colors.lightBlue,));
    }
    return lista;  
  }}



