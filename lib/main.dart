import 'package:flutter/material.dart';
import 'package:ma_wallet/main.dart';
void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final transactions = ["Orange Money", "MTN MoMo", "Achat credit", "Livraison"];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:ThemeData( 
        colorSchemeSeed: Color(0xFF0F2C4D),
        useMaterial3: true,
      ),
      home:Scaffold(
        appBar: AppBar(title: const Text("NimbaPay"),
        backgroundColor: Colors.deepOrange),
        body:
        SafeArea(child: 
                Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.account_balance_wallet, size:80),
              
              const SizedBox(height:16),
              const Text("Solde: 250 000 GNF"),
              const SizedBox(height:24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column (
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Solde disponible"),
                      SizedBox(height:8),
                      Text("250 000 GNF",
                            style:TextStyle(fontSize: 28,fontWeight: FontWeight.bold)),
                    ],),
                )
              ),
              ElevatedButton(
                onPressed: ()=> print("envoyer de l'argent"), 
                child: const Text("Envoyer")),
                
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children:const [
                    Icon(Icons.south_west, color: Colors.green),
                    SizedBox(width:8),
                    Text("Orange Money recu"),
                  ]),
                  const Text("+100 000 GNF",
                              style: TextStyle(fontWeight:FontWeight.bold))
                ],
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, i) {
                    return Card(
                      child: ListTile(
                        leading: const CircleAvatar(child: Icon(Icons.payment)),
                        title: Text(transactions[i]),
                        subtitle: const Text("aujourd hui"),
                        trailing: const Text("+50 000 GNF"),
                      )
                    );
                  }
                ),
              )
          
              
            ],
          ),
        ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
        bottomNavigationBar: NavigationBar( 
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: "Accueil"),
            NavigationDestination(icon: Icon(Icons.history), label: "Historique"),
            NavigationDestination(icon: Icon(Icons.person), label: "Profil"),
          ],
        ),

        ),
      );
          
  }
}




