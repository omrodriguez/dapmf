import 'package:flutter/material.dart';

class PerfilUsuario extends StatelessWidget{
  const PerfilUsuario({super.key});
  final String name = "Juan Pérez";
  final String puesto = "Desarrollador en Flutter";
  final String email = "micorreo@servidor.com";
  final String tel = "+99 (999) 999-9999";
  final String description = "Juan es un muy buen programador en Flutter. Le apasiona usar Flutter para construir aplicaciones para Android e iOS, siempre escuchando su música favorita.";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text("Perfil de usuario", style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: 400, height: 600,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.inversePrimary,
              border: Border.all(width: 3),
              borderRadius: BorderRadius.circular(50),
              boxShadow: [BoxShadow(
                color: Theme.of(context).colorScheme.shadow,                
                spreadRadius: 1,
                blurRadius: 10),]
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                  Container(
                    width: 200, height: 200,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.onInverseSurface,
                      border: Border.all(width: 2),
                      borderRadius: BorderRadius.circular(100),
                      boxShadow: [BoxShadow(
                        color: Theme.of(context).colorScheme.shadow,                
                        spreadRadius: 1,
                        blurRadius: 10),]
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset('assets/img/user_profile.png')),
                  ),
                const Divider(),
                Text(name,
                  style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    fontWeight: FontWeight.bold, 
                    color: Theme.of(context).colorScheme.onPrimary,
                    shadows: [
                      Shadow(
                        color: Theme.of(context).colorScheme.shadow,
                        blurRadius: 10,)
                    ]),
                ),
                const Divider(),
                Container(
                  decoration: BoxDecoration(
                    border: BoxBorder.fromLTRB(bottom: const BorderSide(
                      width: 2, color: Colors.black,
                      style: BorderStyle.solid,
                    ))),
                  child: Text(puesto,
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      fontWeight: FontWeight.w800,                    
                    ),),
                ),
                const Divider(),
                Row(
                  children: [
                    const Spacer(flex: 1,),
                    Expanded( flex: 10,
                      child: Text(description,
                      ),
                    ),
                    const Spacer(flex: 1,)
                  ],
                ),
                const Divider(),
                Text("Contacto:",
                  style: Theme.of(context).textTheme.headlineSmall),
                Text('Email: $email\nTel: $tel', textAlign: TextAlign.center,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}