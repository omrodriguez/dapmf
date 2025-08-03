import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  final String title ="Prueba Stack";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title)),
      body: Center(
          child: Stack(
            alignment: Alignment.bottomRight,
            children: <Widget>[
              Container( width: 130.0, height: 70.0,
                color: Colors.red.shade200,
                child: const Text("Texto 1"),),
              Container( width: 100.0, height: 50.0,
                  color: Colors.blue.shade200,
                  child: const Text("Texto 2"),),
              Positioned( left: 10.0, bottom: 5.0,
                child: Container( width: 70.0, height: 30.0,
                color: Colors.green.shade200,
                child: const Text("Texto 3"),),),],),),);}}

