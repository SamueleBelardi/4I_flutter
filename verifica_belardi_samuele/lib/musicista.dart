import 'package:flutter/material.dart';

class StatoMusicisti extends ChangeNotifier {
  List<Musicista> elencoMusicisti = [
    Musicista("Andrea", true, "Italia", "rock", 1),
    Musicista("Giacomo", false, "America", "pop", 2),
    Musicista("Band", false, "Russia", "classica", 7),
    Musicista("BandDue", true, "Canada", "classica", 11),
  ];

  final controllerNome = TextEditingController();
  final controllerProvenienza = TextEditingController();
  final controllerCategoria = TextEditingController();
  final controllerComponenti = TextEditingController();
  bool valoreCheckBox = false;

  void aggiornaCheckBox(bool? b) {
    valoreCheckBox = b!;
    notifyListeners();
  }

  void aggiungiMusicista(Musicista musicista) {
    elencoMusicisti.add(musicista);
    notifyListeners();
  }

   void rimuoviMusicista(int index) {
    elencoMusicisti.removeAt(index);
    notifyListeners();
  }

  Color getColore(int componenti) {
    if (componenti == 1) {
      return Colors.green;
    } else if (componenti <= 3) {
      return Colors.yellow;
    } else if (componenti <= 10) {
      return Colors.blue;
    } else {
      return Colors.red;
    }
  }

  Image getImage(String categoria) {
    if (categoria == "rock") {
      return Image.asset("assets/img/musica_rock.png");
    } else if (categoria == 'pop') {
      return Image.asset("assets/img/musica_pop.png");
    } else {
      return Image.asset("assets/img/musica_classica.png");
    }
  }
}

class Musicista {
  String nome;
  bool acustica;
  String provenienza;
  String categoria;
  int componenti;

  Musicista(
    this.nome,
    this.acustica,
    this.provenienza,
    this.categoria,
    this.componenti,
  );
}
