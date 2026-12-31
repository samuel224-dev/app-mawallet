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
   void _quantiteChangee(Produit p, int q){
    setState(() {
      _quantites[p.nom]=q;
    });
    //_majArticles();
   }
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