import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:biglietti/nuovo.dart';

void main() {
  runApp(HelloWorld());
}

class Contatto {
  final String nome;
  final String numero;
  Contatto(this.nome, this.numero);
}

class StatoCasa extends ChangeNotifier {
  List<Contatto> elencoNumero = [];

  void aggiungiTelefono(Contatto contatto) {
    elencoNumero.add(contatto);
    notifyListeners();
  }

  void rimuoviTelefono(int index) {
    elencoNumero.removeAt(index);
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
  final controllerNumero = TextEditingController();
  final fontTitle = TextStyle(fontSize: 25, fontWeight: FontWeight.bold);
  final fontSubTitle = TextStyle(fontSize: 15, fontWeight: FontWeight.bold);
  @override
  Widget build(BuildContext context) {
    var statoApplicazione = context.watch<StatoCasa>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('Rubrica')),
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
                    itemCount: statoApplicazione.elencoNumero.length,
                    itemBuilder: (context, index) {
                      final contatto = statoApplicazione.elencoNumero[index];
                      return Container(
                        margin: EdgeInsets.only(left: 5, right: 5, top: 5),
                        child: ListTile(
                          onLongPress: () {
                            statoApplicazione.rimuoviTelefono(index);
                          },
                          title: Text(contatto.nome, style: fontTitle,),
                          subtitle: Text(contatto.numero, style: fontSubTitle,),
                          tileColor: Color.fromARGB(187, 255, 255, 0),
                          trailing: contatto.numero.startsWith('0') ? Icon(Icons.phone): Icon(Icons.smartphone),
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
                    decoration: InputDecoration(hintText: 'telefono'),
                    textAlign: TextAlign.center,
                    controller: controllerNumero,
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 15) ,
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              var lettoreNome = controllerNome.text;
                              var lettoreNumero = controllerNumero.text;
                              Contatto contatto = Contatto(
                                lettoreNome,
                                lettoreNumero
                              );
                              statoApplicazione.aggiungiTelefono(contatto);
                            },
                            child: Text('add'),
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
