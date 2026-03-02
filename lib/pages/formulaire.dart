import 'package:first_project/Models/demande.dart';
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
        child: Padding(
        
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
                       Dialog(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text("Iformations du clients"),
                              Text("Nom:${nomController.text}" ),
                              Text("Prenom:${prenomController.text}"),
                              Text("Numero:${numeroController.text}"),
                              Text("Adress:${addressController.text }" ),
                               ],
                          ),
                        ),
                      );
                    }
                    );
                  }
                  }, child: Text("Soumetre", style: TextStyle(fontWeight: FontWeight.normal))),
                ],
                            ),
              )),
          ),
        ),
      ),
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