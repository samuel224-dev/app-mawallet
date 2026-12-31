import 'package:flutter/material.dart';

void main()=>runApp(const SeletecteurQuantite());
class SeletecteurQuantite extends StatefulWidget {
  const SeletecteurQuantite({super.key});

  @override
  State<SeletecteurQuantite> createState() => _SeletecteurQuantiteState();
}

class _SeletecteurQuantiteState extends State<SeletecteurQuantite> {
  int _quantite=1;
  static const int _prixUnitaire=15000;
  void _incremente(){
    setState(() {
      _quantite++;
    });
  }
  @override
  Widget build(BuildContext context) {
    final total= _quantite* _prixUnitaire;
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("travail du selecteur"),),
        body: Row(
          children: [
            Text("$_quantite"),
            const SizedBox(width: 16),
            Text("$total piece"),
            IconButton(onPressed: _incremente, icon: const Icon(Icons.add))
          ],
        ),
      )
    );
  }
}
