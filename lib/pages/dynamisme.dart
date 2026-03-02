import 'package:flutter/material.dart';

class Dynamisme extends StatefulWidget {
  const Dynamisme({super.key});

  @override
  State<Dynamisme> createState() => _DynamismeState();
}

class _DynamismeState extends State<Dynamisme> {

  int nombre =0;
@override
  void initState() {
    nombre=90;
    super.initState();
   
  }
    
@override
  void dispose() {
   
    super.dispose();
   
  }
    
  String sexe="";

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("Dynamisme"),),
      body: Center(child:
      width>700?
      Row(

mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          GestureDetector(

            onTap: (){
              setState(() {
                sexe="femme";
              });
            
            },
            child: Container(
              alignment: Alignment.center,
              width: MediaQuery.of(context).size.width/2-40,
              height: 50,
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color:sexe =="femme" ? const Color.fromARGB(255, 255, 205, 5) : const Color.fromARGB(255, 255, 255, 255),
                border: Border.all(),
                borderRadius: BorderRadius.circular(9)
              ),
               child: Text("Femme",style: TextStyle(color:sexe =="homme" ? const Color.fromARGB(255, 0, 0, 0) : const Color.fromARGB(255, 255, 255, 255),fontWeight: FontWeight.bold),
               ),
            ),
          ),
          GestureDetector(
            onTap: (){
              setState(() {
                sexe="homme";
              });
            
            },
            child: Container(
              
              alignment: Alignment.center,
              width: MediaQuery.of(context).size.width/2-40,
              height: 50,
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
               decoration: BoxDecoration(
                 color:sexe =="homme" ? const Color.fromARGB(255, 255, 210, 46) : const Color.fromARGB(255, 255, 255, 255),
                border: Border.all(),
                borderRadius: BorderRadius.circular(9)
            
              ),
              child: Text("Homme", style: TextStyle(color:sexe =="homme" ? const Color.fromARGB(255, 255, 255, 255) : const Color.fromARGB(255, 15, 14, 14),fontWeight: FontWeight.bold),
              
              ),
             

            ),
          )
        ],
      ):Column(
mainAxisAlignment: MainAxisAlignment.spaceAround,

 children: [
          GestureDetector(

            onTap: (){
              setState(() {
                sexe="femme";
              });
            
            },
            child: Container(
              alignment: Alignment.center,
              width: MediaQuery.of(context).size.width/2-40,
              height: 50,
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color:sexe =="femme" ? const Color.fromARGB(255, 255, 205, 5) : const Color.fromARGB(255, 255, 255, 255),
                border: Border.all(),
                borderRadius: BorderRadius.circular(9)
              ),
               child: Text("Femme",style: TextStyle(color:sexe =="homme" ? const Color.fromARGB(255, 0, 0, 0) : const Color.fromARGB(255, 255, 255, 255),fontWeight: FontWeight.bold),
               ),
            ),
          ),
          GestureDetector(
            onTap: (){
              setState(() {
                sexe="homme";
              });
            
            },
            child: Container(
              
              alignment: Alignment.center,
              width: MediaQuery.of(context).size.width/2-40,
              height: 50,
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
               decoration: BoxDecoration(
                 color:sexe =="homme" ? const Color.fromARGB(255, 255, 210, 46) : const Color.fromARGB(255, 255, 255, 255),
                border: Border.all(),
                borderRadius: BorderRadius.circular(9)
            
              ),
              child: Text("Homme", style: TextStyle(color:sexe =="homme" ? const Color.fromARGB(255, 255, 255, 255) : const Color.fromARGB(255, 15, 14, 14),fontWeight: FontWeight.bold),
              
              ),
             

            ),
          )
        ],


      )
       ),
      floatingActionButton: FloatingActionButton(onPressed: ( ){
        setState(() {
          nombre++;
        });

        print(nombre);
      },
      child: Icon(Icons.add),
      ),

    );
  }
}