import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(HelloWorld());
}

class Scommessa extends ChangeNotifier {
  bool? scommessa;
  bool? uscito;

  void estrazione() {
    var rng = Random();
    uscito = rng.nextBool();
    notifyListeners();
  } 
}

class HelloWorld extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Scommessa(),
      child: MaterialApp(home: Interfaccia()),
    );
  }
}

class Interfaccia extends StatelessWidget {
  var stileRisposta = TextStyle(
    fontSize: 25,
    color: Colors.black
  );
  Widget testoVittoria(bool? uscito, bool? scommessa) {
    if(uscito == null) {
      return Container();
    }
    if(scommessa == uscito) {
      return Text("hai vinto!!!", style: stileRisposta.copyWith(color: Colors.green));
    } else {
      return Text("hai perso:'(", style: stileRisposta.copyWith(color: Colors.red));
    }
  }
  @override
  Widget build(BuildContext context) {
    var statoApplicazione = context.watch<Scommessa>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('testa o croce'),
      ),
      body: Column(
        children: [
          Spacer(flex: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(flex: 2),
              ElevatedButton(
                onPressed: () {
                  statoApplicazione.estrazione();
                  statoApplicazione.scommessa = false;
                },
                child: Image.asset(
                  "risorse/foto/testa.png",
                  width: 100,
                  height: 100,
                ),
              ),
              Spacer(flex: 1),
              ElevatedButton(
                onPressed: () {
                  statoApplicazione.estrazione();
                  statoApplicazione.scommessa = true;
                },
                child: Image.asset(
                  "risorse/foto/croce.png",
                  width: 100,
                  height: 100,
                ),
              ),
              Spacer(flex: 2),
            ],
          ),
          Spacer(flex: 2,),
          if(statoApplicazione.uscito == false)  Image.asset("risorse/foto/testa.png", width: 100, height: 100,), 
          if(statoApplicazione.uscito == true) Image.asset("risorse/foto/croce.png", width: 100, height: 100,),
          Spacer(flex: 3,),
          testoVittoria(statoApplicazione.uscito, statoApplicazione.scommessa),
          Spacer(flex: 2,)
        ],
      ),
    );
  }
}
