import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'vivaio.dart';

void main() {
  runApp(Vivaio());
}

class Vivaio extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StatoVivaio(),
      child: MaterialApp(home: SchermataPrincipale()),
    );
  }
}

class SchermataPrincipale extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var statoApplicazione = context.watch<StatoVivaio>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('Vivaio')),
      body: Column(
        children: [
          Text(
            "disponibili",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Material(
              color: Colors.black,
              child: ListView.separated(
                padding: const EdgeInsets.all(4),
                itemCount: statoApplicazione.elencoFioriDisponibili.length,
                itemBuilder: (context, index) {
                  Fiore fioreDiQuestoTile =
                      statoApplicazione.elencoFioriDisponibili[index];
                  return ListTile(
                    onTap: () {
                      statoApplicazione.aggiungiAgliScelti(
                        statoApplicazione.elencoFioriDisponibili[index],
                      );
                    },
                    onLongPress: () {
                      statoApplicazione.piantaScelta = index;
                      cambiaPagina(context);
                    },
                    title: Text(
                      statoApplicazione.elencoFioriDisponibili[index].nome,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle:
                        statoApplicazione.fioritura(fioreDiQuestoTile.inizioFioritura) =="sempreverde"
                        ? Text("sempreverde")
                        : Text(
                            "${statoApplicazione.fioritura(fioreDiQuestoTile.inizioFioritura)} - ${statoApplicazione.fioritura(fioreDiQuestoTile.fineFioritura)}",
                          ),
                    trailing: Text(
                      "${statoApplicazione.elencoFioriDisponibili[index].prezzo}€",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    leading: statoApplicazione
                        .elencoFioriDisponibili[index]
                        .immagine,
                    tileColor: statoApplicazione
                        .elencoFioriDisponibili[index]
                        .colorePianta,
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Container(height: 5);
                },
              ),
            ),
          ),

          Text(
            "scelte",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Material(
              color: Colors.black,
              child: ListView.separated(
                padding: const EdgeInsets.all(4),
                itemCount: statoApplicazione.elencoScelte.length,
                itemBuilder: (context, index) {
                  Fiore fioreDiQuestoTile =
                      statoApplicazione.elencoScelte[index];
                  return ListTile(
                    onTap: () {
                      statoApplicazione.quantita(
                        statoApplicazione.elencoScelte[index],
                      );
                    },
                    onLongPress: () {
                      statoApplicazione.rimuoviDagliScelti(fioreDiQuestoTile);
                    },
                    title: Text(
                      statoApplicazione.elencoScelte[index].nome,
                      style: TextStyle(fontSize: 20),
                    ),
                    trailing: Text(
                      "${statoApplicazione.elencoScelte[index].quantita}",
                      style: TextStyle(fontSize: 15),
                    ),
                    tileColor:
                        statoApplicazione.elencoScelte[index].colorePianta,
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Container(height: 5);
                },
              ),
            ),
          ),

          Text(
            "Riassunto",
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          Text(
            'Mesi Fioriti: ${statoApplicazione.mesiFioriti()}',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Bilanciata:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              statoApplicazione.bilanciata()
              ?Icon(Icons.check_box)
              :Icon(Icons.check_box_outline_blank)

            ],
          ),
          Text(
            '${statoApplicazione.totaleCarrello()}',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
        var statoApplicazione = context.watch<StatoVivaio>();
        return Scaffold(
          appBar: AppBar(title: const Text('Descrizione')),
          body: Container(
            padding: const EdgeInsets.all(4),
            alignment: Alignment.center,
            child: Column(
              children: [
                Text(
                  statoApplicazione
                      .elencoFioriDisponibili[statoApplicazione.piantaScelta]
                      .nome,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                statoApplicazione
                    .elencoFioriDisponibili[statoApplicazione.piantaScelta]
                    .immagine,
                Text(
                  statoApplicazione
                      .elencoFioriDisponibili[statoApplicazione.piantaScelta]
                      .descrizione,
                  style: TextStyle(fontSize: 15),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
