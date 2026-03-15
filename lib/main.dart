// import 'package:first_project/pages/dynamisme.dart';
// import 'package:first_project/pages/home_page.dart';
import 'package:first_project/pages/inscription.dart';
// import 'package:first_project/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
// import 'package:first_project/pages/listes_demandes.dart';


Database? database ;

void main() {
  runApp(
    MaterialApp(
      title:"Recyclage des dechets ",
      home: Inscription() ,
      debugShowCheckedModeBanner: false,
    )
  );
}
