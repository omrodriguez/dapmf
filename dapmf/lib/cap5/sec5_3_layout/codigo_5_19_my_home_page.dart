import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  final String title ="Prueba Card";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title)),
      body: Card(
              child: Row(
              children: [
                Container( width: 70.0, height: 30.0,
                  color: Colors.red.shade200,
                  child: const Text("Texto 1"),),
                Container( width: 70.0, height: 30.0,
                  color: Colors.blue.shade200,
                  child: const Text("Texto 2"),),
                Container( width: 70.0, height: 30.0,
                  color: Colors.green.shade200,
                  child: const Text("Texto 3"),),],
              ),),);}}

