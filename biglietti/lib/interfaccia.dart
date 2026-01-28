import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:biglietti/biglietti.dart';

void main() {
  runApp(Principale());
}

class Principale extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StatoBiglietto(),
      child: MaterialApp(home: SchermataPrincipale()),
    );
  }
}

class SchermataPrincipale extends StatelessWidget {
  var fontTitle = TextStyle(fontSize: 25, fontWeight: FontWeight.bold);
  var fontSubTitle = TextStyle(fontSize: 15, fontWeight: FontWeight.bold);
  @override
  Widget build(BuildContext context) {
    var statoApplicazione = context.watch<StatoBiglietto>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('La prima App')),
      body: Container(
        child: Column(
          children: [
            Expanded(
              child: Container(
                margin: EdgeInsets.only(left: 30, right: 30, top: 30),
                child: Material(
                  color: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  child: ListView.separated(
                    padding: const EdgeInsets.all(4.0),
                    itemCount: statoApplicazione.listaProblemi.length,
                    itemBuilder: (context, index) {
                      final biglietto = statoApplicazione.listaProblemi[index];
                      final tileColor = statoApplicazione.getColore(
                        biglietto.difficoltaProblema,
                      );
                      return Container(
                        margin: EdgeInsets.only(left: 5, right: 5, top: 5),
                        child: ListTile(
                          onTap: () {
                            statoApplicazione.spuntaProblema(index);
                          },
                          title: Text(biglietto.persona, style: fontTitle),
                          subtitle: Text(
                            biglietto.problema,
                            style: fontSubTitle,
                          ),
                          tileColor: tileColor,
                          trailing: biglietto.fatto
                              ? Icon(Icons.check_box)
                              : Icon(Icons.check_box_outline_blank),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                          contentPadding: EdgeInsets.only(left: 10, right: 10),
                        ),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return Container(height: 5);
                    },
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Color.fromARGB(187, 255, 255, 0),
                borderRadius: BorderRadius.circular(20),
              ),
              margin: EdgeInsets.all(30),
              padding: EdgeInsets.all(30),
              child: Column(
                children: [
                  Text('da fare: ${statoApplicazione.problemiDaFare()}'),
                  Container(
                    margin: EdgeInsets.only(top: 15),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              cambiaPagina(context);
                            },
                            child: Text('nuovo'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void cambiaPagina(BuildContext context) {
  final controllerProblema = TextEditingController();
  final controllerPersona = TextEditingController();
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) {
        var stato = context.watch<StatoBiglietto>();
        return Scaffold(
          appBar: AppBar(title: const Text('Scegli operazione')),
          body: Container(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Text('problema'),
                      Expanded(
                        child: TextField(
                          textAlign: TextAlign.center,
                          controller: controllerProblema,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Text('gravita'),
                      Expanded(
                        child: Slider(
                          value: stato.difficolta.toDouble(),
                          max: 2,
                          divisions: 2,
                          onChanged: (double valoreCorrente) {
                            stato.aggiornaSlider(valoreCorrente.toInt());
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Text('persona'),
                      Expanded(
                        child: TextField(
                          textAlign: TextAlign.center,
                          controller: controllerPersona,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            var lettorePersona = controllerPersona.text;
                            var lettoreProblema = controllerProblema.text;
                            Biglietto biglietto = Biglietto(
                              lettorePersona,
                              lettoreProblema,
                              false,
                              stato.difficolta,
                            );
                            stato.aggiungiBiglietto(biglietto);
                            Navigator.pop(context);
                          },
                          child: Text('aggiungi'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
