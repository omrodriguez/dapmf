import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool elegido = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Ejemplo de WidgetState"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Checkbox(
                value: elegido,
                side: WidgetStateBorderSide.resolveWith(
                    (Set<WidgetState> states) {
                  if (states.contains(WidgetState.selected)) {
                    return const BorderSide(color: Colors.green);
                  } else if (states.contains(WidgetState.hovered)) {
                    return const BorderSide(color: Colors.deepOrange);
                  } return null;
                  }),
                fillColor: WidgetStateColor.resolveWith(
                  (Set<WidgetState> states) {
                    if (states.contains(WidgetState.hovered)) {
                      return Colors.amber.shade100;
                    } else if (states.contains(WidgetState.selected)){
                      return Colors.lightGreen;
                    } return Colors.lightBlue;
                  }),
                onChanged: (value) {
                  setState(() {
                    elegido = value!;
                  });}),
              Text(elegido?'Verificado ': 'No verificado '),],),],),);}}
