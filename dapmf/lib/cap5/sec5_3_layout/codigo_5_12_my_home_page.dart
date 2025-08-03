import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  final String title ="Prueba Scaffold";

  @override
  Widget build(BuildContext context) {
    ThemeData tema = Theme.of(context);
    var textStyle = tema.textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Scaffold.appBar")),
      body: DefaultTextStyle(
        style: textStyle.titleLarge!,
        child: Center(
          child: 
              Text("Scaffold.body",
                  style: textStyle.titleLarge),
        ),),
      backgroundColor: Colors.lightBlue.shade100,
      bottomNavigationBar: BottomAppBar(
              shape: const CircularNotchedRectangle(),
              child: SizedBox(height: 50.0,
                child: Center(
                  child: Text("Scaffold.buttomNavigationBar",
                  style: textStyle.titleMedium,)),)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => print("¡Botón flotante presionado!"),
        child: const Icon(Icons.add_alert),),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
);}}