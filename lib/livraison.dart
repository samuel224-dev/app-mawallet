import 'dart:ui';

import 'package:flutter/material.dart';

void main()=>runApp(const MonPanierApp());
class MonPanierApp extends StatefulWidget {
  
  const MonPanierApp({super.key});

  @override
  State<MonPanierApp> createState() => _MonPanierAppState();
}

class _MonPanierAppState extends State<MonPanierApp> {
   final panier = ValueNotifier<int>(0);
   final Map<String , int> _quantites={'cahier':1};
   final cahier = const Produit('cahier', 4000);
   final _formKey = GlobalKey<FormState>();
   final _adresseCtrl= TextEditingController();
   void _quantiteChangee(Produit p, int q){
    setState(() {
      _quantites[p.nom]=q<0?0:q;
    });
    _majArticles();
   }
  @override
  void dispose(){
    _adresseCtrl.dispose();
    panier.dispose();
    super.dispose();
  }
  void _majArticles(){
    int total=0;
    for (final q in _quantites.values)
    {
      total+=q;
    }
    panier.value=total;
  }
  Widget build(BuildContext context) {
    final quantiteCahier=_quantites[cahier.nom]?? 0;
    final total= cahier.prix*quantiteCahier;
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
          Column(
            children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              IconButton(onPressed: ()=>_quantiteChangee(cahier,(_quantites['cahier']?? 1)-1), icon: const Icon(Icons.remove)),
              Text('${_quantites['cahier']?? 1}'),
              IconButton(onPressed: ()=>_quantiteChangee(cahier,(_quantites['cahier']?? 1)+1), icon: const Icon(Icons.add)),
            ],),
            ElevatedButton(onPressed: ()=>panier.value++, child: const Text("ajouter")),
            TextButton(onPressed: ()=>panier.value=0, child: const Text("vider")),
            Text("Total: $total pièces"),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _adresseCtrl,
                    decoration: const InputDecoration(labelText: 'adresse de livraison'),
                    validator: (valeur){
                      if(valeur==null || valeur.trim().isEmpty)
                      {
                        return 'Idique un eaddresse de livraison';
                      }
                      return null;
                      
                    },
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(onPressed: (){
                    if(_formKey.currentState!.validate())
                    {
                      //etape suivante
                    }
                  }, child: const Text("Commander"),),
                ],
              )
            )
          ],)
        )
        
      ),
    );
  }
}
class Produit  {
  final String nom;
  final int prix;
  const Produit (this.nom,this.prix);
}