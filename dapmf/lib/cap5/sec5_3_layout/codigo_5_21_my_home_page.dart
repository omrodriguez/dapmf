import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  final String title ="Prueba Padding";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title)),
      body: Center(
        child:  Container(
            width: 150, height: 50,
            decoration: BoxDecoration(
              //color: Theme.of(context).colorScheme.primary,
              border: Border.all(width: 5, color: Colors.blue),
            ),
            child: const Padding(
              padding: EdgeInsets.all(10.0),
              child: Text(style: TextStyle(backgroundColor: Colors.red),
                "Hola"),)),),);}}

