import 'package:first_project/Models/demande.dart';
import 'package:first_project/pages/home_page.dart';
// import 'package:first_project/pages/home_page.dart';
import 'package:first_project/pages/listes_demandes.dart';
// import 'package:first_project/pages/listes_demandes.dart';
import 'package:first_project/pages/region.dart';
import 'package:flutter/material.dart';
import 'package:first_project/main.dart';

class Formulaire extends StatefulWidget {
  const Formulaire({super.key});

  @override
  State<Formulaire> createState() => _FormulaireState();
}

class _FormulaireState extends State<Formulaire> {
  final _formKey = GlobalKey<FormState>();
final nomController = TextEditingController();
final prenomController = TextEditingController();
final numeroController = TextEditingController();
final addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Formulaire"),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 237, 243, 233),
          borderRadius: BorderRadius.circular(12),
        ),
        child: SingleChildScrollView(
          child: Column(
          
            children: [
          
               Padding(
                 padding: const EdgeInsets.all(18.0),
                 child: GestureDetector(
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
               ),
          
                 SizedBox(height: 20,),
              Padding(
              
                padding: const EdgeInsets.all(15.0),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child:Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                            
                                  
                      // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                       Text('Formulaires de demande de collecte', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                       SizedBox(height: 25,),
                      
                      
                        TextFormField(
                         controller :nomController,
                          decoration: InputDecoration(
                             label: Text ("Entrez votre Nom"),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            border: OutlineInputBorder(),
                            enabledBorder: OutlineInputBorder()
                          ),
                          validator: (value){
                            if(value == null || value.isEmpty){
                              return "Champ obligatoire";
                            }
                           return null;
                          },
                        ),
                        SizedBox(height: 25,),
                        TextFormField(
                          controller :prenomController,
                          decoration: InputDecoration(
                            label: Text ("Entrez votre Prenom"),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            border: OutlineInputBorder(),
                            enabledBorder: OutlineInputBorder()
                          ),
                          validator: (value){
                           if(value == null || value.isEmpty){
                              return "Champ obligatoire";
                            }
                            return null;
                          },
                        ),
                         SizedBox(height: 25,),
                        TextFormField(
                          controller :numeroController,
                          decoration: InputDecoration(
                            label: Text ("Entrez votre numéro"),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            border: OutlineInputBorder(),
                            enabledBorder: OutlineInputBorder(),
                          ),
                          validator: (value){
                            if(value == null || value.isEmpty){
                              return "Champ obligatoire";
                            } 
                            return null;  
                          },
                        ),
                         SizedBox(height: 25,),
                        TextFormField(
                          controller :addressController,
                          decoration: InputDecoration(
                            label: Text ("Entrez votre Address"),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            border: OutlineInputBorder(),
                            enabledBorder: OutlineInputBorder()
                          ),
                          validator: (value){
                                if(value == null || value.isEmpty){
                              return "Champ obligatoire";
                            }
                            return null;
                          },
                        ),
                         SizedBox(height: 25,),
                            
                        ElevatedButton(onPressed: (){
                          if (_formKey.currentState!.validate()) {
                            var  nouvelleDemande = Demande(nom: nomController.text, 
                            prenom: prenomController.text,
                             numero: numeroController.text, 
                             address: addressController.text
                             
                             
                             );
                                  
                            ajouterDemande(nouvelleDemande);
                          showDialog(context: context, builder:(context){
                            return 
                          AlertDialog(
                    title: Text("Succès"),
                    content: Text("Votre opération a réussi"),
                    actions: [
              TextButton(
                child: Text("OK"),
                onPressed: () {
                  Navigator.pop(context); // ferme le dialog
              
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ListesDemandes(),
                    ),
                  );
                },
              ),
                    ],
                  );
                          }
                          );
                        }
                        }, child: Text("Soumetre", style: TextStyle(fontWeight: FontWeight.normal))),
                      ],
                                  ),
                    )
                    ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar:  BottomNavigationBar(
        selectedIconTheme: IconThemeData(color: const Color.fromARGB(255, 151, 237, 148)),
      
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
  void ajouterDemande(Demande demande)async{

var id =await database!.insert("Demandes", {
  "nom": demande.nom,
  "prenom": demande.prenom,
  "numero": demande.numero,
  "address": demande.address
});
print(id);
}
}