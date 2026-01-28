import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(HelloWorld());
}

class calcolatrice {
  List<double> calcoliEffettuati = [0.0];
  List<bool> statoSelezione = [false];
}

// La classe StatoOperazioni gestisce la logica e notifica i cambiamenti
class StatoOperazioni extends ChangeNotifier {
  // Ora gestiamo un'istanza della classe calcolatrice
  final calcolatrice _dati = calcolatrice();

  // Getter per accedere facilmente alle liste (opzionale, ma utile)
  List<double> get calcolatriceList => _dati.calcoliEffettuati;
  List<bool> get selezionatoList => _dati.statoSelezione;

  void aggiungi(double numero) {
    _dati.calcoliEffettuati.add(numero + _dati.calcoliEffettuati[_dati.calcoliEffettuati.length - 1]);
    _dati.statoSelezione.add(false);
    notifyListeners();
  }

  void sottrai(double numero) {
    _dati.calcoliEffettuati.add(_dati.calcoliEffettuati[_dati.calcoliEffettuati.length - 1] - numero);
    _dati.statoSelezione.add(false);
    notifyListeners();
  }

  void pulisci() {
    _dati.calcoliEffettuati = [0.0];
    _dati.statoSelezione = [false];
    notifyListeners();
  }

  void sposta(int index) {
    double numero = _dati.calcoliEffettuati[index];
    _dati.calcoliEffettuati.removeAt(index);
    _dati.calcoliEffettuati.add(numero);
    _dati.statoSelezione[index] = true;
    notifyListeners();
  }
}

class HelloWorld extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StatoOperazioni(),
      child: MaterialApp(home: SchermataPrincipale()),
    );
  }
}

class SchermataPrincipale extends StatelessWidget {
  var font = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);
  final controllerNumero = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var statoApplicazione = context.watch<StatoOperazioni>();
    // Utilizziamo i nuovi getter per accedere ai dati
    var calcoli = statoApplicazione.calcolatriceList;
    // var selezioni = statoApplicazione.selezionatoList; // al momento non usata nella UI

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('Calcolatrice')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Material(
              color: Colors.orange,
              child: ListView.separated(
                padding: const EdgeInsets.all(4.0),
                itemCount: calcoli.length, // Usa la lista tramite il getter
                itemBuilder: (context, index) {
                  return ListTile(
                    onTap: () {
                      statoApplicazione.sposta(index);
                    },
                    title: Text('${calcoli[index]}', style: font,), // Usa la lista tramite il getter
                    leading: calcoli[index] >= 0 ? Icon(Icons.favorite) : Icon(Icons.alarm), // Usa la lista tramite il getter
                    tileColor: Colors.yellow,
                    subtitle: calcoli[index] >= 0 ? Text('numero positivo ${calcoli[index]}') : null, // Usa la lista tramite il getter
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Container(
                    height: 5,
                  );
                },
              ),
            ),
          ),
          TextField(textAlign: TextAlign.center, controller: controllerNumero),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {
                  var lettoreBase = controllerNumero.text;
                  statoApplicazione.aggiungi(double.parse(lettoreBase));
                },
                child: Text("+", style: font),
              ),
              ElevatedButton(
                onPressed: () {
                  var lettoreBase = controllerNumero.text;
                  statoApplicazione.sottrai(double.parse(lettoreBase));
                },
                child: Text("-", style: font),
              ),
              ElevatedButton(
                onPressed: () {
                  statoApplicazione.pulisci();
                },
                child: Text("C", style: font),
              ),
            ],
          ),
        ],
      ),
    );
  }
}