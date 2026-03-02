// import 'package:first_project/pages/dynamisme.dart';
import 'package:first_project/pages/home_page.dart';
// import 'package:first_project/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
Database? database ;

void main() {
  runApp(
    MaterialApp(
      title:"Recyclage des dechets ",
      home: HomePage() ,
      debugShowCheckedModeBanner: false,
    )
  );
}
