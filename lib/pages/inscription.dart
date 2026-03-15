import 'package:first_project/pages/home_page.dart';
import 'package:first_project/pages/verifier.dart';
import 'package:flutter/material.dart';

class Inscription extends StatefulWidget {
  const Inscription({super.key});

  @override
  State<Inscription> createState() => _InscriptionState();
}

class _InscriptionState extends State<Inscription> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // child: Padding(
          // padding: const EdgeInsets.all(10.0),
          child: Container(

            decoration: BoxDecoration(
             color: const Color.fromARGB(255, 220, 255, 203).withOpacity(0.5)
            ),
            
            child: ListView(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      
                      decoration: BoxDecoration(
                        
                        // color: const Color.fromARGB(255, 255, 254, 254),
                        borderRadius: BorderRadius.circular(25),
                        
                      ),
                      child:CircleAvatar(
                        radius: 60,
                        backgroundColor: const Color.fromARGB(255, 95, 157, 2).withOpacity(0.2),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                          child: Image.asset('assets/images/logo.png',
                          width: 80, height: 80,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12,),
                Center(child: Text("Bienvenue", style: TextStyle(
                  color: const Color.fromARGB(255, 39, 38, 38), fontSize: 25,
                  fontWeight: FontWeight.bold
                ),)),
                 SizedBox(height: 10),
                 Center(child: Text(" Connecter vous pour acceder a votre espace",
                 style: TextStyle(
                  color: Colors.grey
                 ),)),
                 SizedBox(height: 12,),
                 Center(
                   child: Padding(
                     padding: const EdgeInsets.all(20.0),
                     child: Container(
                     
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: const Color.fromARGB(255, 253, 255, 252)
                      ),
                       child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(30.0),
                            child: Container(
                              decoration: BoxDecoration(
                                // color: const Color.fromARGB(255, 255, 255, 255)
                              ),
                              child: Form(
                                child: Column(
                                  children: [
                                    TextFormField(
                                      
                                     decoration: InputDecoration(
                                      filled: true,
                                      fillColor: const Color.fromARGB(255, 238, 242, 238),
                                       border: OutlineInputBorder(
                                        borderSide: BorderSide(color:Color.fromARGB(255, 211, 212, 211))
                                       ),
                                      enabledBorder: OutlineInputBorder(),
                                      label: Row(
                                        children: [
                                          Icon(Icons.person,
                                           color: Colors.lightGreen,),
                                          Text("Nom",
                                           style: TextStyle(
                                          color: Colors.grey
                                            ),)
                                        ],
                                      )
                                     )
                                    ),
                                    SizedBox(height: 20,),
                                    TextFormField(
                                     decoration: InputDecoration(
                                       filled: true,
                                      fillColor: const Color.fromARGB(255, 238, 242, 238),
                                       border: OutlineInputBorder(),
                                      //  enabledBorder: OutlineInputBorder(),
                                      label: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                             
                                              children: [
                                                Icon(Icons.lock,
                                                color: Colors.lightGreen,),
                                                Text("Email",
                                                 style: TextStyle(
                                             color: Colors.grey
                                              ),),
                                              ],
                                             ),
                                              Icon(Icons.mail,color: Colors.grey,),
                                          ],
                                        ),
                                      )
                                     )
                                    ),
                                    SizedBox(height: 20,),
                                    TextFormField(
                                     decoration: InputDecoration(
                                       filled: true,
                                      fillColor: const Color.fromARGB(255, 238, 242, 238),
                                       border: OutlineInputBorder(),
                                      //  enabledBorder: OutlineInputBorder(),
                                      label: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                             
                                              children: [
                                                Icon(Icons.lock,
                                                color: Colors.lightGreen,),
                                                Text("Mot de passe",
                                                 style: TextStyle(
                                             color: Colors.grey
                                              ),),
                                              ],
                                             ),
                                              Icon(Icons.visibility,color: Colors.grey,),
                                          ],
                                        ),
                                      )
                                     )
                                    ),
                                    SizedBox(height: 20,),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: Text("Mot de pass oublié ?",style: TextStyle(color: const Color.fromARGB(255, 144, 234, 47)),)),
                                      SizedBox(height: 30,),
                                      
                                      ElevatedButton(
                                               onPressed: () {
                                             Navigator.pushReplacement(
                      context, 
                     MaterialPageRoute(builder:(context)=>Verifier(),),);
                                               },
                                             style: ElevatedButton.styleFrom(
                                              backgroundColor: const Color.fromARGB(255, 129, 225, 105).withOpacity(0.6),      // couleur du bouton
                                               foregroundColor: const Color.fromARGB(255, 240, 194, 194),      // couleur du texte / icône
                             elevation: 6,                       // ombre
                            padding: const EdgeInsets.symmetric(
                            horizontal: 100,
                              vertical: 10,
                                            ),
                                               shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10), // coins arrondis
                                          ),
                                        ),
                                             child: const Text("inscription",
                                             style: TextStyle(
                                              color: Color.fromARGB(255, 235, 244, 224)
                                             ),),
                                 )
                                  ],
                                )),
                            ),
                          ),
                          SizedBox(height: 8,),
                          Text("ou"),
                          SizedBox(height: 25,),
                                 
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Déja inscrit ?  ",
                              style: TextStyle(
                                color: Colors.grey
                              ),),
                              TextButton(onPressed: (){
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => Verifier()),
                                );
                              }, child: Text("Connectez vous "
                              ,style: TextStyle(
                                color: const Color.fromARGB(255, 131, 202, 49)
                              ),),),
                              // Text("S'inscrire "
                              // ,style: TextStyle(
                              //   color: const Color.fromARGB(255, 131, 202, 49)
                              // ),),
                              Icon(Icons.arrow_right)
                            ],
                          ),
                         
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                            
                              Image.asset('assets/images/9c0ffbb7-e002-4474-b4db-96df02d97f66_removalai_preview.png',
                                  height: 30, width: 30,),
                            
                                SizedBox(width: 8,),
                                Text("Continuer avec Google",
                                style: TextStyle(
                                   fontSize: 18,
                                   fontWeight: FontWeight.bold 
                                )
                                ),
                                
                              ],
                            ),
                          )
                        ],
                       ),
                     ),
                   ),
                 ),
              ],
            ),
          ),
        // ),
      ),
    );
  }
}