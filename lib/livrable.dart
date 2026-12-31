void main(){
final List<Transaction> transactions = [
  Transaction("Envoi recu", 10000, true),
  Transaction("paiement livraison",20000, true),
  Transaction("remboursement", 123000, true),
  Transaction("abonnement", 23000, false),
  Transaction("achat boutique", 44000, true),
  Transaction("recharge de piece", 56000, false),
  Transaction("recharge de credit",12000, true),
  ];
  print(formaterPieces(calculerSolde(transactions)));
  print(formaterPieces(calculerSolde(<Transaction>[])));
}
 String formaterPieces(int montant)
{
  final signe = montant< 0 ? "-": "";
  final s= montant.abs().toString();
  final tampon = StringBuffer();
  for (int i=0 ;i<s.length;i++)
  {
    if (i>0 && (s.length -1)%3==0)
    {
      tampon.write(" ");
    }
    tampon.write(s[i]);
  }
  return "$signe${tampon.toString()} pièces";
}
 int calculerSolde( List<Transaction> transactions){
  int solde=0;
  for (final t in transactions){
    if(t.entrant){
      solde += t.montant;
    }else{
      solde -= t.montant;
    }
  }
  return solde;
 }
 class Transaction{
  final String libelle;
  final int montant ;
  final bool entrant;
  Transaction(this.libelle,this.montant, this.entrant);
 }



 