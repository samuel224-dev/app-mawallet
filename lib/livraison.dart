import 'dart:ui';

import 'package:flutter/material.dart';

void main()=>runApp(const MonPanierApp());
enum EtatPanier {chargement,ok, erreur, vide}
class MonPanierApp extends StatefulWidget {
  
  const MonPanierApp({super.key});

  @override
  State<MonPanierApp> createState() => _MonPanierAppState();
}

class _MonPanierAppState extends State<MonPanierApp> {
   final panier = ValueNotifier<int>(0);
   final stylo = const Produit('stylo', 1000);
   final cahier = const Produit('cahier', 4000);
   final sac = const Produit('sac', 3000);
   late final List<Produit> _Produits=[cahier, stylo,sac];
   final Map <String, int> _quantites ={
    'cahier': 1,
    'stylo':1,
    'sac':1,
   };
   EtatPanier _etat=EtatPanier.ok;
   final bic = const Produit('bic', 2000);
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
    for (final p in _Produits)
    {
      total += _quantites[p.nom]??0;
    }
    panier.value=total;
  }
  Widget build(BuildContext context) {
    final total= stylo.prix*(_quantites['stylo']??0)+
     cahier.prix*(_quantites['cahier']??0)+
     sac.prix*(_quantites['sac']??0);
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
        body: _etat==EtatPanier.chargement
        ?const Center(child: CircularProgressIndicator())
        : _etat == EtatPanier.erreur
         ?Center(
          child: Column(
            children: [
              const Text('Impossible de charger le panier'),
              const SizedBox(height: 12,),
              ElevatedButton(onPressed: (){
                setState(() {
                  _etat=EtatPanier.ok;
                });
              }, child: const Text("reessayer"),),
            ]
          ),
         )
         :_etat==EtatPanier.vide
         ?Center(
          child: Column(
            children: [
              const Text("panier vide"),
              const SizedBox(height: 12,),
              ElevatedButton(onPressed: (){
                setState(() {
                  _quantites['cahier']=1;
                  _quantites['stylo']=1;
                  _quantites['sac']=1;
                  _etat= EtatPanier.ok;
                });
                _majArticles();
              }, child: const Text("remplir"),),
            ]
          ),
         )
         :Center(
          child: Column(
            children: [
              Column(
            children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(cahier.nom),
                Text('${_quantites['cahier']?? 1}'),
              IconButton(onPressed: ()=>_quantiteChangee(cahier,(_quantites['cahier']?? 1)-1), icon: const Icon(Icons.remove)),
              IconButton(onPressed: ()=>_quantiteChangee(cahier,(_quantites['cahier']?? 1)+1), icon: const Icon(Icons.add)),
            ],),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(sac.nom),
                Text('${_quantites['sac']?? 1}'),
              IconButton(onPressed: ()=>_quantiteChangee(sac,(_quantites['sac']?? 1)-1), icon: const Icon(Icons.remove)),
              IconButton(onPressed: ()=>_quantiteChangee(sac,(_quantites['sac']?? 1)+1), icon: const Icon(Icons.add)),
            ],),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(stylo.nom),
                Text('${_quantites['stylo']?? 1}'),
              IconButton(onPressed: ()=>_quantiteChangee(stylo,(_quantites['stylo']?? 1)-1), icon: const Icon(Icons.remove)),
              IconButton(onPressed: ()=>_quantiteChangee(stylo,(_quantites['stylo']?? 1)+1), icon: const Icon(Icons.add)),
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
            ]
          ),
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
