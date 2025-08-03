import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  final String title ="Prueba Align";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title)),
      body: Center(
        child:  Container(
            width: 150, height: 150,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              border: Border.all(width: 5),
            ),
            child: const Align(
              alignment: Alignment.bottomRight,
              child: Icon(Icons.android, size: 50,),
            )),),);}}

