import 'package:flutter/material.dart';
import 'codigo_7_9_pagina_login.dart';
import 'codigo_7_6_my_home_page.dart';

void main() {
  runApp(MyApp(),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurpleAccent),
        useMaterial3: true,
      ),
      onGenerateRoute: (settings) {
        switch(settings.name) {
          case '/login' : return MaterialPageRoute(
            builder: (context) {
              return const PaginaLogin();});
          case '/' : 
            var args = (settings.arguments != null)? 
              settings.arguments as LoginData 
              : LoginData("","","");
            return MaterialPageRoute(
              builder: (context) {
                return MyHomePage(nombre: args.nombre, email: args.email, pass: args.pass);
              });
          default: {
            assert(false, 'La página ${settings.name} no está implementada');
            return null;
          }}},
      initialRoute: '/login',);}}