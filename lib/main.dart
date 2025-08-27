import 'package:flutter/material.dart';
import 'package:frappuccino/views/home.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      //title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
      ),
      home: Home(),
    );
  }
}



/* 

Fond vert foncé	#2F7F34 (approx.)
Vert bouton / cercle	#4CAF50 (souvent utilisé)
Fond beige global	#F2EEE5 (approx.)
Texte (noir très foncé)	#212121 ou #333333
Crème du Frappuccino	#F3E5AB (teinte crème) 


*/