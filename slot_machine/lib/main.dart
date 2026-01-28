  import 'package:flutter/material.dart';
  import 'package:provider/provider.dart';
  import "dart:math";
  void main() {
    runApp(Doppio());
  }

  class Scommessa extends ChangeNotifier{
    List <int> estrazioni = [0,0,0];
    int contatore = 0;
    List <AssetImage> immagini = [
      AssetImage("risorse/immagini/ciccio.png",),
      AssetImage("risorse/immagini/jorko.png",),
      AssetImage("risorse/immagini/marza.png",),
      AssetImage("risorse/immagini/mastino.png",),
    ];

    void estrazione() {
      var rng = Random();
      for (int i = 0; i < estrazioni.length; i++) {
        estrazioni[i] = rng.nextInt(4);
      }
      contatore++;
      notifyListeners();
    }

    var stileTesto = TextStyle(fontSize: 80, color: Colors.black);
    Widget controlloVittoria(int imgUno, int imgDue, int imgTre) {
      if (imgUno == imgDue && imgUno == imgTre) {
        return Text("JACKPOT", style: stileTesto);
      }
      if (imgUno == imgDue || imgUno == imgTre || imgDue == imgTre) {
        return Text("BIG WIN", style: stileTesto);
      } 
      return Text("HAI PERSO", style: stileTesto);
    }
  }

  class Doppio extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return ChangeNotifierProvider(
        create: (context) => Scommessa(),
        child: MaterialApp(
          home: SchermataPrincipale(),
        ),
      );
    }
  }
  class SchermataPrincipale extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      var statoApplicazione = context.watch<Scommessa>();
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text('Slot machine'),
        ),
        body:
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(flex: 1,),
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 500),
                  transitionBuilder: (Widget figlio, Animation <double> animazione) {
                    return RotationTransition(turns: animazione, child: figlio);
                  },
                  child: Image(
                    image: statoApplicazione.immagini[statoApplicazione.estrazioni[0]],
                    height: 300,
                    key: ValueKey<int>(statoApplicazione.contatore),  
                  ) ,
                ),
                Spacer(flex: 1,),
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 500),
                  transitionBuilder: (Widget figlio, Animation <double> animazione) {
                    return RotationTransition(turns: animazione, child: figlio);
                  },
                  child: Image(
                    image: statoApplicazione.immagini[statoApplicazione.estrazioni[1]],
                    height: 300,
                    key: ValueKey<int>(statoApplicazione.contatore),  
                  ) ,
                ),
                Spacer(flex: 1,),
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 500),
                  transitionBuilder: (Widget figlio, Animation <double> animazione) {
                    return RotationTransition(turns: animazione, child: figlio);
                  },
                  child: Image(
                    image: statoApplicazione.immagini[statoApplicazione.estrazioni[2]],
                    height: 300,
                    key: ValueKey<int>(statoApplicazione.contatore),  
                  ) ,
                ),
                Spacer(flex: 1,),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                statoApplicazione.estrazione();
              },
              child: Text("gira"),
            ),
              Center(
              child: statoApplicazione.controlloVittoria(
                statoApplicazione.estrazioni[0],
                statoApplicazione.estrazioni[1],
                statoApplicazione.estrazioni[2],
              ),
            )
          
          ],
        )
      );
    }
  }