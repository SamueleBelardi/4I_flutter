import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(HelloWorld());
}

class calcolatrice {
  List<double> valoriNumerici = [];
  List<bool> statiBooleani = [];
}

class StatoOperazioni extends ChangeNotifier {
  List<double> calcolatrice = [0.0]; 
  List<bool> selezionato = [false];

  void aggiungi(double numero) {
    calcolatrice.add(numero + calcolatrice[calcolatrice.length - 1]);
    selezionato.add(false);
    notifyListeners();
  }

  void sottrai(double numero) {
    calcolatrice.add(calcolatrice[calcolatrice.length - 1] - numero);
    selezionato.add(false);
    notifyListeners();
  }

  void pulisci() {
    calcolatrice = [0.0];
    selezionato = [false];
    notifyListeners();
  }

  void sposta(int index) {
    double numero = calcolatrice[index];
    calcolatrice.removeAt(index);
    calcolatrice.add(numero);
    selezionato[index] = true;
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
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('Calcolatrice')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            // container che è in grado di gestire le liste
            child: Material(
              color: Colors.orange,
              child: ListView.separated(
                padding: const EdgeInsets.all(4.0),
                itemCount: statoApplicazione.calcolatrice.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    onTap: () {
                      statoApplicazione.sposta(index);
                    },
                    title: Text('${statoApplicazione.calcolatrice[index]}',style: font,),
                    leading: statoApplicazione.calcolatrice[index] >= 0 ? Icon(Icons.favorite) : Icon(Icons.alarm),
                    tileColor: Colors.yellow, //tileColor,
                    subtitle: statoApplicazione.calcolatrice[index] >= 0 ? Text('numero positivo ${statoApplicazione.calcolatrice[index]}') : null,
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
