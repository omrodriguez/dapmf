import 'package:flutter/material.dart';
// import 'cap5/codigo_5_3_my_home_page.dart';
// import 'cap5/sec5_2_txt/codigo_5_4_my_home_page.dart';
// import 'cap5/sec5_2_txt/codigo_5_5_my_home_page.dart';
// import 'cap5/sec5_2_txt/codigo_5_6_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_9_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_11_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_12_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_13_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_14_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_15_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_16_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_17_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_18_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_19_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_20_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_21_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_22_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_23_my_home_page.dart';
// import 'cap5/sec5_3_layout/codigo_5_24_my_home_page.dart';
// import 'cap5/sec5_4_image/codigo_5_25_my_home_page.dart';
// import 'cap5/sec5_4_image/codigo_5_26_my_home_page.dart';
// import 'cap5/sec5_4_image/codigo_5_27_my_home_page.dart';
// import 'cap5/sec5_4_image/codigo_5_28_my_home_page.dart';
// import 'cap5/sec5_4_image/codigo_5_29_my_home_page.dart';
// import 'cap5/sec5_5_btn/codigo_5_30_my_home_page.dart';
// import 'cap5/sec5_5_btn/codigo_5_31_my_home_page.dart';
// import 'cap5/sec5_5_btn/codigo_5_33_my_home_page.dart';
// import 'cap5/sec5_5_btn/codigo_5_34_my_home_page.dart';
// import 'cap5/sec5_5_btn/codigo_5_35_my_home_page.dart';
// import 'cap5/sec5_5_btn/codigo_5_36_my_home_page.dart';
// import 'cap5/sec5_5_btn/codigo_5_36a_my_home_page.dart';
// import 'cap5/sec5_5_btn/codigo_5_37_my_home_page.dart';
// import 'cap5/sec5_5_btn/codigo_5_38_my_home_page.dart';
// import 'cap5/sec5_5_btn/codigo_5_39_my_home_page.dart';
// import 'cap5/sec5_6_gestos/codigo_5_40_my_home_page.dart';
// import 'cap6/sec6_1_estado_app/codigo_6_6_my_home_page.dart';
// import 'cap6/sec6_2_captura_datos/codigo_6_7_my_home_page.dart';
// import 'cap6/sec6_2_captura_datos/codigo_6_8_my_home_page.dart';
// import 'cap6/sec6_2_captura_datos/codigo_6_9_my_home_page.dart';
// import 'cap6/sec6_2_captura_datos/codigo_6_10_my_home_page.dart';
// import 'cap6/sec6_2_captura_datos/codigo_6_11_my_home_page.dart';
// import 'cap6/sec6_2_captura_datos/codigo_6_12_my_home_page.dart';
// import 'cap6/sec6_2_captura_datos/codigo_6_13_my_home_page.dart';
// import 'cap6/sec6_3_listas/codigo_6_14_my_home_page.dart';
// import 'cap6/sec6_3_listas/codigo_6_15_my_home_page.dart';
// import 'cap6/sec6_3_listas/codigo_6_16_my_home_page.dart';
// import 'cap6/sec6_3_listas/codigo_6_17_my_home_page.dart';
// import 'cap6/sec6_3_listas/codigo_6_18_my_home_page.dart';
// import 'cap6/sec6_3_listas/codigo_6_19_my_home_page.dart';
// import 'cap6/sec6_4_toast/codigo_6_20_my_home_page.dart';
// import 'cap6/sec6_4_toast/codigo_6_21_my_home_page.dart';
// import 'cap6/sec6_5_seleccion/codigo_6_22_my_home_page.dart';
// import 'cap6/sec6_5_seleccion/codigo_6_23_my_home_page.dart';
// import 'cap6/sec6_5_seleccion/codigo_6_24_my_home_page.dart';
// import 'cap6/sec6_5_seleccion/codigo_6_25_my_home_page.dart';
// import 'cap6/sec6_5_seleccion/codigo_6_26_my_home_page.dart';
// import 'cap6/sec6_6_dinamismo/codigo_6_27_my_home_page.dart';
// import 'cap6/sec6_7_progreso/codigo_6_28_my_home_page.dart';
// import 'cap6/sec6_7_progreso/codigo_6_29_my_home_page.dart';
import 'cap6/sec6_7_progreso/codigo_6_30_my_home_page.dart';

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
      home: MyHomePage(),
    );}
}