import 'package:flutter/material.dart';

void main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("NimbaPay"),
        backgroundColor: Colors.deepOrange,),
        body:Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.account_balance_wallet, size:80),
              const SizedBox(height:16),
              const Text("Solde: 250 000 GNF"),
              const SizedBox(height:24),
              ElevatedButton(
                onPressed: ()=> print("envoyer de l'argent"), 
                child: const Text("Envoyer"))

            ],
          )
        )
      )
          
    );
  }
}

