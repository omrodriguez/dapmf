import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Ejemplo de Botón flotante"),
      ),
      body: Scaffold(
        body: Column(
          children: [
            Spacer(),
            Row(children: [
              Spacer(),Text("Small"),Spacer(),
              FloatingActionButton.small(
                onPressed: () => print('Se agregó un nuevo contacto'),
                backgroundColor: Colors.amberAccent,
                child: Icon(Icons.contact_phone),
              ),Spacer()],),
            Row(children: [
              Spacer(), Text("Regular"),Spacer(),
              FloatingActionButton(
                onPressed: () => print('Se agregó un nuevo contacto'),
                backgroundColor: Colors.amberAccent,
                child: Icon(Icons.contact_phone),
              ),Spacer(),],),
            Row(children: [
              Spacer(),Text("Large"),Spacer(),
              FloatingActionButton.large(
                onPressed: () => print('Se agregó un nuevo contacto'),
                backgroundColor: Colors.amberAccent,
                child: Icon(Icons.contact_phone),
              ),Spacer(),],),
            Row(children: [
              Spacer(),Text("Extended"),Spacer(),
              FloatingActionButton.extended(
                onPressed: () => print('Se agregó un nuevo contacto'),
                backgroundColor: Colors.amberAccent,
                icon: Icon(Icons.contact_phone),
                label: Text("Agregar")
              ),Spacer(),],),
          Spacer(),],),),);}}
