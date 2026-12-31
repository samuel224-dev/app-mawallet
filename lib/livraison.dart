import 'package:flutter/material.dart';

void main()=>runApp(const MonPanierApp());
class MonPanierApp extends StatefulWidget {
  
  const MonPanierApp({super.key});

  @override
  State<MonPanierApp> createState() => _MonPanierAppState();
}

class _MonPanierAppState extends State<MonPanierApp> {
   final panier = ValueNotifier<int>(0);
  @override
  void dispose(){
    panier.dispose();
    super.dispose();
  }
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner:  false,
      home: Scaffold(
        appBar:  AppBar(title: Text("mon panier"),
        actions: [
          ValueListenableBuilder(
            valueListenable: panier,
             builder: (context,nb,_)=> Badge(
              label: Text("$nb"),
              child: const Icon(Icons.shopping_cart),
             ),),
             const SizedBox(width: 16),
        ],),
        body: Center(child: 
          Column(children: [
            ElevatedButton(onPressed: ()=>panier.value++, child: const Text("ajouter")),
            TextButton(onPressed: ()=>panier.value=0, child: const Text("vider")),
          ],)
        )
        
      ),
    );
  }
}