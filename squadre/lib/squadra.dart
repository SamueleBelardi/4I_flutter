import 'package:flutter/material.dart';

class StatoSquadre extends ChangeNotifier{
  
  List<Squadra> elencoSquadre = [
    Squadra("Squadra A" ,["a", "b", "c"], 100, 2),
    Squadra("Squadra B", ["a", "b", "c"], 200, 5),
    Squadra("Squadra C" ,["a", "b", "c"], 300, 7)
  ];

  String elencoComponenti(List<String> squadra) {
    String listaUnita = squadra.join(', ');
    return listaUnita;
  }

  Color getColore(int gare) {
    if(gare <= 3) {
      return Colors.red[300]!; // Light green
    } else {
      if(gare <= 6) {
        return Colors.orange[300]!; // Light green
      } else {
        return Colors.green[300]!; // Light green
      }
    }
  }

  aumentoPunteggio() {

  }
}

class Squadra {
  String nome;
  List<String> componenti;
  int puntiTotali;
  int numeroGare;

  Squadra(this.nome, this.componenti, this.puntiTotali, this.numeroGare);
}