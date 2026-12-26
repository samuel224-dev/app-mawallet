void main() {
 final List<int> montants =[30000,-30000,28888,-150000,90000,-7000,56777,67999,-90000,
    80000,20000,120000,70000,-560000];
print(formaterPieces(calculerSolde(montants)));
print(formaterPieces(calculerSolde(<int>[])));
final maListe = [123999,5667,3355];
var total= 0;
for (final liste in maListe){
  total= total + liste;
  print("on ajoute ${liste}, et on obtient ${total}");
}
print(etatSolde(2000));
}
int calculerSolde(List <int> montants){
  var total=0;
  for (final montant in montants){
    total+=montant;
  }
  return total;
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
  return tampon.toString();
}
String etatSolde(int solde)
{
  if(solde<10000)
  {
    return "faible";
  }else if (solde<=0)
  {
    return "epuise";
  }else 
  {
    return "c'est bon deja";
  }
}
