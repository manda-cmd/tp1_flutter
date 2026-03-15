import 'package:first_project/pages/formulaire.dart';
import 'package:first_project/pages/home_page.dart';
import 'package:first_project/pages/listes_demandes.dart';
import 'package:flutter/material.dart';

class Regions extends StatefulWidget {
  const Regions({super.key});

  @override
  State<Regions> createState() => _RegionsState();
}

class _RegionsState extends State<Regions> {

  List<String> regions = [" Savane", "Kara", "Centrale", "Plateau", "Maritime"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
       title: Text("Regions"),
        ),

          body:SizedBox(
            // height: 400,
            child: ListView.builder(
              itemCount: regions.length,
           itemBuilder: (context, index) {

               return GestureDetector(
              onTap: (){
                showDialog(context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text("Disponibilité"),
                    content: Text("RecycHub n'est pas encore disponible dans la region ${regions[index]} pour le moment"),
                    actions: [
                      TextButton(
                        onPressed: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Formulaire()),
                          );
                        },
                        child:  Text('OK'),
                      ),
                    ],
                  );
                },
                );
              },
              
              child: Container(
                height: 90,
                width:MediaQuery.of(context).size.width,
                  margin: EdgeInsets.all( 12),
                  padding: EdgeInsets.all( 24),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 107, 226, 111).withOpacity(0.2),
                    border: Border.all(color: const Color.fromARGB(255, 32, 195, 26), strokeAlign: 3),
                    borderRadius: BorderRadius.circular( 24)
                  ),
                child: Text(regions[index], style: TextStyle( color: const Color.fromARGB(255, 3, 71, 5), fontSize: 18 , fontWeight: FontWeight.bold) ,)
              ),
            );
           },
         
                    
            
                  ),
          ),
bottomNavigationBar:  BottomNavigationBar(
showSelectedLabels: true,
        showUnselectedLabels: true,
         type: BottomNavigationBarType.fixed,
       backgroundColor: const Color.fromARGB(255, 238, 242, 240),
        items:[
        BottomNavigationBarItem (icon: IconButton(onPressed: (){
             Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => HomePage()),
                                );
        }, icon: Icon(Icons.home, size: 30, color: const Color.fromARGB(255, 41, 105, 73),)), label: "Home"),
        BottomNavigationBarItem(icon: IconButton(onPressed: (){
            Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(builder: (context) => HomePage()),
                                  );
        }, icon: Icon(Icons.price_change_outlined, size: 30, color: const Color.fromARGB(255, 36, 117, 76),)), label: "Tarifs"),
        BottomNavigationBarItem(icon: IconButton(onPressed: (){
            Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(builder: (context) => ListesDemandes()),
                                  );
        }, icon: Icon(Icons.history, size: 30, color: const Color.fromARGB(255, 33, 93, 63),)), label: "Info"), 
        BottomNavigationBarItem(icon: IconButton(onPressed: (){
            Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(builder: (context) => ListesDemandes()),
                                  );
        }, icon: Icon(Icons.settings, size: 30, color: const Color.fromARGB(255, 43, 111, 66),)), label: "Settings"), 
      ]),
    );
  }
}