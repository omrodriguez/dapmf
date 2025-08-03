import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  final String title ="Prueba Container";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title)),
      body: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10.0),
                margin: const EdgeInsets.all(5.0),
                color: Colors.red.shade200,
                child: const Text("Texto 1"),),
              Container(
                padding: const EdgeInsets.all(30.0),
                margin: const EdgeInsets.all(15.0),
                color: Colors.blue.shade200,
                child: const Text("Texto 2")),
              Container(
                padding: const EdgeInsets.all(20.0),
                margin: const EdgeInsets.all(10.0),
                color: Colors.green.shade200,
                transform: Matrix4.rotationZ(-0.2),
                child: const Text("Texto 3")),],
          ));}}
