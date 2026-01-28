import 'package:flutter/material.dart';

class Biglietto {
  String problema;
  String persona;
  bool fatto;
  int difficoltaProblema;

  Biglietto(this.problema, this.persona, this.fatto, this.difficoltaProblema);
}

class StatoBiglietto extends ChangeNotifier {
  List<Biglietto> listaProblemi = [];
  List<String> coloreDifficolta = [];
  int difficolta = 0;

  int problemiDaFare() {
    int x = 0;
    for(var i = 0; i < listaProblemi.length; i++) {
      if(listaProblemi[i].fatto == false) {
        x++;
      }
    }
    return x;
  }

  void aggiornaSlider(int nuovo) {
    difficolta = nuovo;
    notifyListeners();
  }

  void aggiungiBiglietto(Biglietto biglietto) {
    listaProblemi.add(biglietto);
    notifyListeners();
  }

  void spuntaProblema(int index) {
    listaProblemi[index].fatto = !listaProblemi[index].fatto;
    notifyListeners();
  }

  Color getColore(int diff) {
    switch (diff) {
      case 0:
        return Colors.green[300]!; // Light green
      case 1:
        return Colors.orange[300]!; // Light orange
      default :
        return Colors.red[300]!;   // Light red
    }
  }
}