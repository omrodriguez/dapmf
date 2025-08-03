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
            children: <Widget>[
              Positioned(
                top: 10,
                left: 10,
                child: Text("Texto Ejemplo",
                  style: TextStyle(
                    fontSize: 40,
                    color: Colors.blueGrey.shade200,
                  ),),),
              Text("Texto Ejemplo", 
                style: TextStyle(fontSize: 40,
                foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 6
                ..color = Colors.deepOrange),),
              Text("Texto Ejemplo",
              style: TextStyle(
                fontSize: 40,
                color: Colors.deepOrange.shade100,
              ),),],),),);}}

