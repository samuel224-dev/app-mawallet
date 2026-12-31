import 'package:flutter/material.dart';

void main()=> runApp(const Bac());
class Bac extends StatefulWidget {
  const Bac({super.key});

  @override
  State<Bac> createState() => _BacState();
}

class _BacState extends State<Bac> {
  int _quantite = 1;
  static const _prixUnitaire=23000;
  void _Plus(){
    setState(() {
      _quantite++;
    });
  }
  void _moins(){
    if (_quantite>1)
    {
      setState(() {
        _quantite--;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    final total=_quantite*_prixUnitaire;
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("livrable"), backgroundColor: Colors.green,),
        body:  Column(
      mainAxisSize: MainAxisSize.min,
      children: [
      Text("Quantité: $_quantite"),
      Text("Total: $total pièce"),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(onPressed: _moins,  icon: const Icon(Icons.remove)),
          Text("$_quantite"),
          IconButton(onPressed: _Plus, icon: const Icon(Icons.add)),
        ],)
    ],),
      )
    );
  }
}