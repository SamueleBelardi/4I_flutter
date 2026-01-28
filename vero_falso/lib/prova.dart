import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(Doppio());
}

class Domanda {
  String testo;
  bool rispostaCorretta;

  Domanda(this.testo, this.rispostaCorretta);
}

class StatoVeroFalso extends ChangeNotifier {
  int punteggio = 0;
  int domandaAttuale = 0;
  bool? risposta = null;
  List<Domanda> domande = [
    Domanda("I cani fanno miao?", false),
    Domanda("Il triangolo ha tre lati?", true),
    Domanda("Il sole tramonta a est", false),
    Domanda("Ci sono dodici mesi in un'anno", true),
    Domanda("I pinguini sono uccelli che sanno volare", false),
    Domanda("hai finito il gioco", false),
  ];

  void controlloRisposta (int domanda) {
    if(risposta == domande[domanda] && domanda < domande.length) {
      punteggio++;
    }
    if(domanda < domande.length) {
      domandaAttuale++;
    }
    risposta = null;
    notifyListeners();
  }
}

class Doppio extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StatoVeroFalso(),
      child: MaterialApp(home: SchermataPrincipale()),
    );
  }
}

class SchermataPrincipale extends StatelessWidget {
  final sp = ElevatedButton.styleFrom(
    minimumSize: Size(200, 100),
    backgroundColor: Colors.black,
    foregroundColor: Colors.blueAccent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(10)),
    ),
    );
  var graficaTesti = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold
  );
  @override
  Widget build(BuildContext context) {
    var stato = context.watch<StatoVeroFalso>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('memory')),
      body: Column(
        children: [
          Spacer(flex: 1,),
          Text("Punteggio: ${stato.punteggio}", style: graficaTesti,),
          Spacer(flex: 2,),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 40.0,  
              ),
            child: Text("${stato.domande[stato.domandaAttuale]}", style: graficaTesti,)
          ),
          Spacer(flex: 1,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(flex: 1,),
              ElevatedButton( 
                style: sp,
                onPressed: () {
                  stato.risposta = true;
                  stato.controlloRisposta(stato.domandaAttuale);
                },
                child: Text("Vero", style: TextStyle(fontSize: 30))
              ),
              Spacer(flex: 1,),
              ElevatedButton(
                style: sp, 
                onPressed: () {
                  stato.risposta = false;
                  stato.controlloRisposta(stato.domandaAttuale);
                },
                child: Text("Falso", style: TextStyle(fontSize: 30))
              ),
              Spacer(flex: 1,),
            ],
          ),
          Spacer(flex: 1,),
        ],
      ),  
    );
  }
}
