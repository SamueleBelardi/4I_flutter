import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(HelloWorld());
}

class Casa {
  String nome;
  int costoMQ;
  int numeriMQ;
  bool garage;
  Casa(this.nome, this.costoMQ, this.numeriMQ, this.garage);
}

class StatoCasa extends ChangeNotifier {
  List<Casa> listaCasa = [];
  List<Casa> listaFiltarti = [
    Casa('ciao', 0, 0, false)
  ];
  bool valoreCheckBox = false;
  int sogliaAcquisti = 0;

  StatoCasa() {
    for(var i = 0; i < listaCasa.length; i++) {
      if(costoCasa(i) < sogliaAcquisti) {
        listaFiltarti.add(listaCasa[i]);
      }
    }
  }

  void aggiungiCasa(Casa casa) {
    listaCasa.add(casa);
    notifyListeners();
  }

  void aggiornaCheckBox(bool? b) {
    valoreCheckBox = b!;
    notifyListeners();
  }

  void rimuoviCasa(int index) {
    listaCasa.removeAt(index);
    notifyListeners();
  }

  int costoCasa(int index) {
    return listaCasa[index].costoMQ * listaCasa[index].numeriMQ;
  }

  List<int> condizioneItemBuilder() {
    List<int> list = [];
    list.add(listaCasa.length);
    return list;
  }

  void controlloSoglia(int nuovo) {
    sogliaAcquisti = nuovo;
    notifyListeners();
  }
}

class HelloWorld extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StatoCasa(),
      child: MaterialApp(home: SchermataPrincipale()),
    );
  }
}

class SchermataPrincipale extends StatelessWidget {
  final controllerNome = TextEditingController();
  final controllerPrezzoMQ = TextEditingController();
  final controllerNumeroMQ = TextEditingController();
  var fontTitle = TextStyle(fontSize: 25, fontWeight: FontWeight.bold);
  var fontSubTitle = TextStyle(fontSize: 15, fontWeight: FontWeight.bold);
  @override
  Widget build(BuildContext context) {
    var statoApplicazione = context.watch<StatoCasa>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('Spesa')),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('risorse/foto/casa kaufmann.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(left: 30, right: 30),
              child: Slider(
                value: statoApplicazione.sogliaAcquisti.toDouble(),
                max: 1000000,
                divisions: 100,
                label: "${statoApplicazione.sogliaAcquisti / 1000}k",
                onChanged: (double valoreCorrente) {
                  statoApplicazione.controlloSoglia(
                    valoreCorrente.toInt(),
                  );
                },
              )
            ),
            Expanded(
              child: Container(
                margin: EdgeInsets.only(left: 30, right: 30),
                child: Material(
                  color: Colors.transparent,
                  child: ListView.separated(
                    padding: const EdgeInsets.all(4.0),
                    itemCount: statoApplicazione.listaCasa.length, 
                    itemBuilder: (context, index) {
                      return ListTile(
                        onLongPress: () {
                          statoApplicazione.rimuoviCasa(index);
                        },
                        title: Text(
                          '${statoApplicazione.listaFiltarti[index].nome}',
                          style: fontTitle,
                        ),
                        subtitle: Text(
                          '${statoApplicazione.listaFiltarti[index].costoMQ}€ mq, ${statoApplicazione.listaCasa[index].numeriMQ} mq, ---> ${statoApplicazione.costoCasa(index)}€',
                          style: fontSubTitle,
                        ),
                        trailing: statoApplicazione.listaFiltarti[index].garage
                            ? Icon(Icons.car_crash)
                            : null,
                        tileColor: statoApplicazione.sogliaAcquisti > statoApplicazione.costoCasa(index) 
                            ? Color.fromARGB(187, 255, 0, 0)
                            : Color.fromARGB(187, 0, 255, 0),
                        shape: StadiumBorder(
                          side: BorderSide(
                            color: Colors.black,
                            width: 3.0,
                          ),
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
                borderRadius: BorderRadius.circular(
                  20,
                ), 
              ),
              margin: EdgeInsets.all(30),
              padding: EdgeInsets.all(30),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(hintText: 'nome'),
                    textAlign: TextAlign.center,
                    controller: controllerNome,
                  ),
                  TextField(
                    decoration: InputDecoration(hintText: 'costo mq'),
                    textAlign: TextAlign.center,
                    controller: controllerPrezzoMQ,
                  ),
                  TextField(
                    decoration: InputDecoration(hintText: 'mq'),
                    textAlign: TextAlign.center,
                    controller: controllerNumeroMQ,
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: statoApplicazione.valoreCheckBox, 
                        onChanged: (b) {
                          statoApplicazione.aggiornaCheckBox(b);
                        }
                        ),
                      Text('garage'),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            var lettoreNome = controllerNome.text;
                            var lettorePrezzoMQ = controllerPrezzoMQ.text;
                            var lettoreNumeroMQ = controllerNumeroMQ.text;
                            Casa casa = Casa(
                              lettoreNome,
                              int.parse(lettorePrezzoMQ),
                              int.parse(lettoreNumeroMQ),
                              statoApplicazione.valoreCheckBox,
                            );
                            statoApplicazione.aggiungiCasa(casa);
                          },
                          child: Text('add'),
                        ),
                      ),
                    ],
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
