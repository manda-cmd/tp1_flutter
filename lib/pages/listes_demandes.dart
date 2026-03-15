import 'package:first_project/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:first_project/Models/demande.dart';

class ListesDemandes extends StatefulWidget {
  const ListesDemandes({super.key});

  @override
  State<ListesDemandes> createState() => _ListesDemandesState();
}

class _ListesDemandesState extends State<ListesDemandes> {
  List<Demande> Demandes = [];

  @override
  void initState() {
    super.initState();
    chargerDemandes();
  }

  Future<void> chargerDemandes() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'recyc.db');
    final database = await openDatabase(path);
    final List<Map<String, dynamic>> demandes =
        await database.query('demandes');
    debugPrint("Rows:${demandes.length}");

    setState(() {
      Demandes = demandes
          .map((demande) => Demande(
                nom: demande['nom'],
                prenom: demande['prenom'],
                numero: demande['numero'],
                address: demande['address'],
                id: demande['id'],
              ))
          .toList();
    });
  } // <-- fermeture de chargerDemandes

  void modifierDemande(Demande deman, BuildContext context) async {
    final _formKey = GlobalKey<FormState>();
    final nomController = TextEditingController(text: deman.nom);
    final prenomController = TextEditingController(text: deman.prenom);
    final numeroController = TextEditingController(text: deman.numero);
    final addressController = TextEditingController(text: deman.address);

    await showDialog(
    
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Modifier la demande"),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Container(

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(255, 234, 249, 220).withOpacity(0.6),
              ),
              child: Column(
                
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nomController,
                     decoration: InputDecoration(
                         label: Text ("Entrez votre Nom"),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder()
                      ),
                  ),
                   SizedBox(height: 25,),
                  TextFormField(
                    controller: prenomController,
                   decoration: InputDecoration(
                         label: Text ("Entrez votre Prénom"),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder()
                      ),
                  ),
                   SizedBox(height: 25,),
                  TextFormField(
                    controller: numeroController,
                   decoration: InputDecoration(
                         label: Text ("Entrez votre Numero"),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder()
                      ),
                  ),
                   SizedBox(height: 25,),
                  TextFormField(
                    controller: addressController,
                    decoration: InputDecoration(
                      label: Text("Entrez votre Adresse"),
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      border: OutlineInputBorder(),
                      enabledBorder: OutlineInputBorder()
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (_formKey.currentState?.validate() ?? false) {
                final databasePath = await getDatabasesPath();
                final path = join(databasePath, 'recyc.db');
                final database = await openDatabase(path);
                await database.update(
                  'demandes',
                  {
                    'nom': nomController.text,
                    'prenom': prenomController.text,
                    'numero': numeroController.text,
                    'address': addressController.text,
                  },
                  where: 'id = ?',
                  whereArgs: [deman.id],
                );
                Navigator.of(context).pop();
                chargerDemandes();
              }
            },
            child: const Text("Enregistrer"),
          ),
        ],
      ),
    );
  }

   void suprimerDemande(Demande deman, BuildContext context) async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'recyc.db');
    final database = await openDatabase(path);
    await database.delete('demandes', where: 'id = ?', whereArgs: [deman.id]);
    chargerDemandes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Listes des demandes"),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: Demandes.length,
          itemBuilder: (context, index) {
            final demande = Demandes[index];
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      const Color.fromARGB(255, 24, 218, 30).withOpacity(0.6),
                  child: Text(demande.nom[0].toUpperCase(),
                      style: const TextStyle(
                          color: Color.fromARGB(255, 5, 110, 49),
                          fontWeight: FontWeight.bold)),
                ),
                title: Text("Nom: ${demande.nom} "),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Prenom: ${demande.prenom}"),
                    Text("Numéro: ${demande.numero}"),
                    Text("Adresse: ${demande.address}"),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () => modifierDemande(demande, context),
                      
                      icon: Icon(Icons.edit,
                          color: const Color.fromARGB(255, 24, 218, 30)
                              .withOpacity(0.6)),
                    ),
                    IconButton(
                      onPressed: () => suprimerDemande(demande, context), 
                        // suppression
                      
                      icon: const Icon(Icons.delete,
                          color: Color.fromARGB(255, 255, 0, 0)),
                    ),
                  ],
                ),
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