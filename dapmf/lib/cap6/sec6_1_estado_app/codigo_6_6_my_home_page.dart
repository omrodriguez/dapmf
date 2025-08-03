import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key}) {
    print("Ejecución del constructor de StatefulWidget");
  }

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int contador = 0;

  _MyHomePageState(){
    print("Ejecución del construtor de State");
  }

  @override
  void initState() {
    print("Ejecución del método State.initState()");
    super.initState();
  }

  @override
  void didChangeDependencies(){
    print("Ejecución del método State.didChangeDependencies()");
    super.didChangeDependencies();
  }

  @override
  void didUpdateWidget(oldWidget) {
    print("Ejecución del método State.didUpdateWidget()");
    super.didUpdateWidget(oldWidget);
  }

  @override
  void deactivate(){
    print("Ejecución del método State.deactivate()");
    super.deactivate();
  }

  @override
  void dispose(){
    print("Ejecución del método State.dispose()");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("Ejecución del método State.build()");
    return Center(
        child: SizedBox( width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Spacer(),
              Text("Presionado:\n $contador \nveces"),
              const SizedBox(height: 10.0,),
              ElevatedButton(onPressed: () => setState(() {
                print("Ejecución del método State.setState()");
                ++contador;
              }), 
                child: const Text("Sumar uno"),),
              const Spacer()
            ],),),);}}

