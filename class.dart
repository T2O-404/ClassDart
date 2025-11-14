void main() {

  List<int?> notesClass = [15, 8, 20, null, 10, 8, null];


// Supprime les null et les doublons
 var notesFinale = notesClass
   .where((element) => element != null)
   .cast<int>()
   .toSet()
   .toList();


// Additionne les nombres de notes finales
  var totalNote = 0;
  for(var note in notesFinale) {
    totalNote = totalNote + note;
  }


// Nombre de Notes
  var nombreDeNote = notesFinale.length;


  // Moyenne
 double moyenneClass  = totalNote / nombreDeNote;

  // Pire et meilleur note
notesFinale.sort();
var pireNote = notesFinale.first;
var meilleurNote = notesFinale.last;


// Nombre de réussites (note >= 10)
int nombreReussi = notesFinale.where((note) => note >= 10).length;


  // PRINT
print("Notes Nettoyées : $notesFinale\n"
      "Moyenne : $moyenneClass\n"
      "La pire note : $pireNote\n"
      "La meilleure note : $meilleurNote\n"
      "Admis : $nombreReussi");
}
