import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(HelloWorld());
}

class Alimento {
  String nome;
  double prezzo;
  bool comprato;
  Alimento(this.nome, this.prezzo, this.comprato);
}

class StatoSpesa extends ChangeNotifier {
  List<Alimento> spesa = [];

  void aggiungiAlimento(Alimento alimento) {
    spesa.add(alimento);
    notifyListeners();
  }

  void aggiornaSpesa(int index) {
    spesa[index].comprato = true;
    notifyListeners();
  }

  void cancellaAlimento(int index) {
    spesa.removeAt(index);
    notifyListeners();
  }

  int oggettiComprati() {
    int elementiComprati = 0;
    for (var i = 0; i < spesa.length; i++) {
      if (spesa[i].comprato) {
        elementiComprati++;
      }
    }
    return elementiComprati;
  }
}

class HelloWorld extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StatoSpesa(),
      child: MaterialApp(home: SchermataPrincipale()),
    );
  }
}

class SchermataPrincipale extends StatelessWidget {
  final controllerNome = TextEditingController();
  final controllerPrezzo = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var statoApplicazione = context.watch<StatoSpesa>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('Spesa')),
      body: Column(
        children: [
          Expanded(
            child: Material(
              color: Colors.orange,
              child: ListView.separated(
                padding: const EdgeInsets.all(4.0),
                itemCount: statoApplicazione.spesa.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    onTap: () {
                      statoApplicazione.aggiornaSpesa(index);
                    },
                    onLongPress: () {
                      statoApplicazione.cancellaAlimento(index);
                    },
                    title: Text(
                      '${statoApplicazione.spesa[index].nome} ${statoApplicazione.spesa[index].prezzo}',
                    ),
                    tileColor: Colors.yellow,
                    trailing: statoApplicazione.spesa[index].comprato == true
                        ? Icon(Icons.cancel_presentation_sharp)
                        : Icon(Icons.check_box_outline_blank),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Container(height: 5);
                },
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  color: Colors.blue,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text("cosa:"),
                          Expanded(
                            child: TextField(
                              textAlign: TextAlign.center,
                              controller: controllerNome,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text("quanto:"),
                          Expanded(
                            child: TextField(
                              textAlign: TextAlign.center,
                              controller: controllerPrezzo,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  var lettoreNome = controllerNome.text;
                  var lettorePrezzo = controllerPrezzo.text;
                  statoApplicazione.aggiungiAlimento(
                    Alimento(lettoreNome, double.parse(lettorePrezzo), false),
                  );
                },
                child: Text('${statoApplicazione.oggettiComprati()}'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
