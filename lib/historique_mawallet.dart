import 'package:flutter/material.dart';


void main()=> runApp(MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> transactions= ["acha", "mtn momo", "recharge de pièce", 
    "wassa money", "addition","Ria", "paiement livraison", "recharge de picket","achat de pain"
    "paiement recu","achat boutique","transfert effectué","cadeau recu","remboursement"];
    final List<int> montants =[30000,-30000,28888,-150000,90000,-7000,56777,67999,-90000,
    80000,20000,120000,70000,-560000];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:ThemeData( 
        colorSchemeSeed: Color(0xFF0F2C4D),
        useMaterial3: true,
      ),
      home:Scaffold(
        appBar: AppBar(title: Text("Historique"),),
        body:
        ListView.builder(
          itemCount: transactions.length,
          itemBuilder: (context, i){
            final entree= montants[i] > 0;
            return Card(
                      child: ListTile(
                        leading: CircleAvatar(child: Icon(  
                          entree? Icons.south_west: Icons.north_east
                        ),),
                        title: Text(transactions[i]),
                        subtitle:  Text("aujourd hui"),
                        trailing: Text(
                          "${entree? '+' : '-'}${montants[i].abs()} pièces",
                          style: TextStyle(color: entree? Colors.green: Colors.red),
                        ),
                      )
                    );
          }
           ),
            floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
        bottomNavigationBar: NavigationBar( 
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: "Accueil"),
            NavigationDestination(icon: Icon(Icons.history), label: "Historique"),
          ],
        ),
      )
    );
  }
}
