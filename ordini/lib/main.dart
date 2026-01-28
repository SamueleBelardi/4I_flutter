import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
void main() {
  runApp( HelloWorld() );
}

class VoceMenu {
  String nomePiatto = '';
  double prezzo = 0;
  int numeroOrdini = 0;

  VoceMenu (String nomePiatto, double prezzo, int numeroOrdini) {
    this.nomePiatto = nomePiatto;
    this.prezzo = prezzo;
    this.numeroOrdini = numeroOrdini;
  }
}

class StatoOrdine extends ChangeNotifier {
  List<VoceMenu> menu = [
    VoceMenu('antipasto', 6.0, 0),
    VoceMenu('cappelletti', 10.0, 0),
    VoceMenu('carbonara', 7.5, 0),
    VoceMenu('amatriciana', 6.5, 0),
    VoceMenu('costarelle', 12.0, 0),
    VoceMenu('dolce', 4.5, 0),
  ];

  void incrementa(int index) {
    menu[index].numeroOrdini++;
    notifyListeners();
  }

  void reset(int index) {
    menu[index].numeroOrdini = 0;
    notifyListeners();
  }

  double totale() {
    double conto = 0;
    for(var i = 0; i < menu.length; i++) {
      conto += menu[i].prezzo * menu[i].numeroOrdini;
    }
    return conto;
  }
}
class HelloWorld extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StatoOrdine(),
      child: MaterialApp(
        home: SchermataPrincipale(),
      ),
    );
  }
}
class SchermataPrincipale extends StatelessWidget {
  var font = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);
  var fontConto = TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.yellow);
  @override
  Widget build(BuildContext context) {
    var statoApplicazione = context.watch<StatoOrdine>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('La prima App'),
      ),
      body: Material(
        color: Colors.orange,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Expanded(
              // container che è in grado di gestire le liste
              child: Container(
                child: ListView.separated(
                  padding: const EdgeInsets.all(4.0),
                  itemCount: statoApplicazione.menu.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      onTap: () {
                        statoApplicazione.incrementa(index);
                      },
                      onLongPress: () {
                        statoApplicazione.reset(index);
                      },
                      title: Text('${statoApplicazione.menu[index].nomePiatto} ${statoApplicazione.menu[index].prezzo}',style: font,),
                      tileColor: Colors.yellow,
                      trailing: Text('${statoApplicazione.menu[index].numeroOrdini}'),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text("totale:"),
                Container(
                  color: Colors.brown,
                  child: Text("${statoApplicazione.totale()}", style: fontConto),
                  padding: EdgeInsets.all(20.0),
                  margin: EdgeInsets.only(bottom: 40.0),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}