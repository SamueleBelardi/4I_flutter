import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'squadra.dart';

void main() {
  runApp(HelloWorld());
}

class HelloWorld extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StatoSquadre(),
      child: MaterialApp(home: SchermataPrincipale()),
    );
  }
}

class SchermataPrincipale extends StatelessWidget {
  @override
  var fontTitle = TextStyle(fontSize: 25, fontWeight: FontWeight.bold);
  var fontSubTitle = TextStyle(fontSize: 15, fontWeight: FontWeight.bold);
  var fontPunti = TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
  Widget build(BuildContext context) {
    var statoApplicazione = context.watch<StatoSquadre>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('Squadres')),
      body: Column(
        children: [
          Text("Squadre"),

          Expanded(
            child: Material(
              child: ListView.separated(
                padding: const EdgeInsets.all(4),
                itemCount: statoApplicazione.elencoSquadre.length,
                itemBuilder: (context, index) {
                  Squadra squadraSelezionata = statoApplicazione.elencoSquadre[index];
                  return ListTile(
                    onTap: () {
                      
                    },
                    title: Text(
                      squadraSelezionata.nome,
                      style: fontTitle
                    ),
                    subtitle: Text(
                      statoApplicazione.elencoComponenti(squadraSelezionata.componenti),
                      style: fontSubTitle,
                    ),
                    trailing: Text(
                      "${squadraSelezionata.puntiTotali}",
                      style: fontPunti,
                    ),
                    tileColor: statoApplicazione.getColore(squadraSelezionata.numeroGare),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Container(height: 5);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void cambiaPagina(BuildContext context) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) {
        var stato = context.watch<StatoSquadre>();
        return Scaffold(
          appBar: AppBar(title: const Text('Scegli operazione')),
          body: Column(
            children: [
              Text("Aumenta Punteggio"),
              ElevatedButton(onPressed:() {
                stato.aumentoPunteggio(stato.elencoSquadre[stato.].puntiTotali)
              }, child: Text("Aumenta P")
              ),

              Text("Aumenta Gare"),
              ElevatedButton(onPressed: (){

              }, child: Text("Aumenta G"))
            ],
          )
        );
      },
    ),
  );
}
