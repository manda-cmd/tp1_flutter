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
            height: 400,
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
                          Navigator.pop(context);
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

    );
  }
}