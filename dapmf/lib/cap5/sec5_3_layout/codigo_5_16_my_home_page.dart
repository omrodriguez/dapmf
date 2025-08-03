import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  final String title ="Prueba BoxDecoration";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title)),
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body: Center(
        child: Container(
          width: 200, height: 200,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            border: Border.all(width: 5),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text("Este es un ejemplo de texto en el contenedor", 
            style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),),
        ),),);}}
