import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  final String title ="Prueba TextTheme";

  @override
  Widget build(BuildContext context) {
    ThemeData tema = Theme.of(context);
    var textStyle = tema.textTheme;
    var colorScheme = tema.colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title)),
      body: DefaultTextStyle(
        style: textStyle.titleLarge!,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text("Display Large", 
                style: textStyle.displayLarge,),
              Text("Headline Large",
                  style: textStyle.headlineLarge,),
              Text("Title Large",
                  style: textStyle.titleLarge),
              Text("Label Large",
                  style: textStyle.labelLarge?.copyWith(
                          color: colorScheme.onPrimary,
                          backgroundColor: colorScheme.primary),),
              Text("Label medium",
                  style: textStyle.labelMedium?.copyWith(
                          color: colorScheme.onSecondary,
                          backgroundColor: colorScheme.secondary),),
              Text("Label small",
                  style: textStyle.labelSmall?.copyWith(
                          color: colorScheme.onTertiary,
                          backgroundColor: colorScheme.tertiary),),
            ],),),));}}
