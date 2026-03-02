import 'package:first_project/main.dart';
import 'package:first_project/pages/formulaire.dart';
import 'package:first_project/pages/region.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
// import '/Models/demande.dart';


// import 'region.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override 
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
  
 initializedDatabase();

    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 24, 218, 30).withOpacity(0.6),
        title: const Text("RecycHub", style:TextStyle(color:Color.fromARGB(255, 5, 110, 49), fontWeight: FontWeight.bold)),
        actions: [
          Icon(Icons.search),
          Icon(Icons.account_circle),
          Icon(Icons.more_vert),
        ],
      ),
      body:  Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 237, 248, 229),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          
          child: SingleChildScrollView(
            child: Column(
              children:[
                Image.asset("assets/images/logo.png", width: 150, height: 90),
                
             Text("Bienvenue sur la plateforme RecycHub", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
             SizedBox(height: 20),
             Stack(
              alignment: Alignment.center,
               children: [
                 ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child : Image.asset('assets/images/video.jpg',
                   width: MediaQuery.of(context).size.width - 40,
                   height: 200,
                   fit: BoxFit.cover,     
                  ),
                 ),
                 Icon( Icons.play_circle_outline_rounded, size: 80, color: Colors.white),
               ],
             ),
             SizedBox(height: 20),
              Text("Des ordures qui vous dérange ?",  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 71, 209, 75))),
              SizedBox(height: 20),
              GestureDetector(
        
                onTap: (){
                    Navigator.push(
                      context,
                     MaterialPageRoute(builder: (context) =>
                     
                       Formulaire()),
        
                     );
                },
                child: Container(
                  padding: EdgeInsets.all( 12),
                   height: 50,
                  width: MediaQuery.of(context).size.width - 80,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 75, 185, 79).withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                 
                   child: Center(child: Text('Demander une collecte', style:TextStyle(color: Colors.white, fontSize: 16) )),
                ),
              ),
              SizedBox(height: 20),
               GestureDetector(
                 onTap: (){
                    Navigator.push(
                      context,
                     MaterialPageRoute(builder: (context) =>
                     
                       Regions()),
        
                     );
                },
                 child: Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 218, 234, 218).withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                   padding: EdgeInsets.all( 12),
                   height: 50,
                  child: Text("Choisissez votre region", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 71, 209, 75)))),
               ),
              SizedBox(height: 20),
              Text("Types de dchets ", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 53, 70, 54))),
              SizedBox(height: 20),
             Row(
              crossAxisAlignment: CrossAxisAlignment.center,
               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                     children:[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset('assets/images/OIP.webp',
                       width: MediaQuery.of(context).size.width / 2 - 40,
                       height: 150,
                       fit: BoxFit.cover,
                      )),
                      
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Text("Organique", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 23, 138, 27))),
                        ),
                     ],
                ),
                Column(
                     children:[
                      ClipRRect(
                         borderRadius: BorderRadius.circular(16),
                        child: Image.asset('assets/images/plastique.jpg', 
                        
                         width: MediaQuery.of(context).size.width/2 - 40,
                         height: 150,
                          fit: BoxFit.cover,
                         
                        )
                        ),
                       
                        Padding(

                          padding: const EdgeInsets.all(15.0),
                          child: Text("Plastique", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 34, 142, 37))),
                        ),
                     ],
                ),
              //  SizedBox(width: 20),
               ],),
            ],
            ),
          ),
        ),
      ),
     
      bottomNavigationBar:

    
  //      Row(
  //   crossAxisAlignment: CrossAxisAlignment.center,
  //   mainAxisAlignment: MainAxisAlignment.spaceAround,
  //   children: [
  //      Icon(Icons.home, size: 50, color: Colors.black),
  //      Icon(Icons.price_change_outlined, size: 50, color: Colors.black, ), 
  //        Icon(Icons.history, size: 50, color: Colors.black,),
  //       Icon(Icons.settings, size: 50, color: Colors.black,),
  //   ],
  // ),

       BottomNavigationBar(

       backgroundColor: const Color.fromARGB(255, 98, 243, 103),
        items:[
        BottomNavigationBarItem(icon: Icon(Icons.home, size: 30, color: const Color.fromARGB(255, 180, 184, 181),), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.price_change_outlined, size: 30, color: const Color.fromARGB(255, 178, 181, 178), ), label: "Price"), 
        BottomNavigationBarItem(icon: Icon(Icons.history, size: 30, color: const Color.fromARGB(255, 180, 184, 181),), label: "Info"), 
        BottomNavigationBarItem(icon: Icon(Icons.settings, size: 30, color: const Color.fromARGB(255, 180, 184, 181),), label: "Settings"), 
      ]),
      
    );

  }
  void initializedDatabase()async{
String path = join(await getDatabasesPath(), 'recyc.db');
database = await openDatabase(
  path,
  version: 1,
  onCreate: (db, version){
    db.execute('''
      CREATE TABLE Demandes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nom TEXT,
        prenom TEXT,
        numero TEXT,
        address TEXT,
      )
    ''');
  },
);


 }

}