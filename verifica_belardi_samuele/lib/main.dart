import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'musicista.dart';

void main() {
  runApp(HelloWorld());
}

class HelloWorld extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StatoMusicisti(),
      child: MaterialApp(home: SchermataPrincipale()),
    );
  }
}

class SchermataPrincipale extends StatelessWidget {
  var fontTitle = TextStyle(fontSize: 25, fontWeight: FontWeight.bold);
  var fontSubTitle = TextStyle(fontSize: 15, fontWeight: FontWeight.bold);
  @override
  Widget build(BuildContext context) {
    var statoApplicazione = context.watch<StatoMusicisti>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('Verifica')),
      body: Column(
        children: [
          Expanded(
            child: Material(
              child: ListView.separated(
                padding: const EdgeInsets.all(4),
                itemCount: statoApplicazione.elencoMusicisti.length,
                itemBuilder: (context, index) {
                  Musicista musicistaSelezionato =
                      statoApplicazione.elencoMusicisti[index];
                  return ListTile(
                    onTap: () {
                      statoApplicazione.rimuoviMusicista(index);
                    },
                    title: Text(musicistaSelezionato.nome, style: fontTitle),
                    subtitle: Text(
                      musicistaSelezionato.provenienza,
                      style: fontSubTitle,
                    ),
                    leading: musicistaSelezionato.acustica
                        ? Icon(Icons.power)
                        : Icon(Icons.power_off),
                    trailing: statoApplicazione.getImage(
                      musicistaSelezionato.categoria,
                    ),
                    tileColor: statoApplicazione.getColore(
                      musicistaSelezionato.componenti,
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Container(height: 5);
                },
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Material(
                  color: Colors.lightBlue,
                  child: Container(
                    padding: EdgeInsets.only(bottom: 30, top: 30),
                    alignment: Alignment.center,
                    child: ElevatedButton(
                      onPressed: () {
                        cambiaPagina(context);
                      },
                      child: Text("+", style: fontTitle),
                    ),
                  ),
                ),
              ),
            ],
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
        var stato = context.watch<StatoMusicisti>();
        return Scaffold(
          appBar: AppBar(title: const Text('Aggiungi Musicista')),
          body: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  decoration: InputDecoration(hintText: 'nome'),
                  textAlign: TextAlign.center,
                  controller: stato.controllerNome,
                ),
                Row(
                  children: [
                    Checkbox(
                      value: stato.valoreCheckBox,
                      onChanged: (b) {
                        stato.aggiornaCheckBox(b);
                      },
                    ),
                    Text('acustica'),
                  ],
                ),
                TextField(
                  decoration: InputDecoration(hintText: 'provenienza'),
                  textAlign: TextAlign.center,
                  controller: stato.controllerProvenienza,
                ),
                TextField(
                  decoration: InputDecoration(hintText: 'categoria'),
                  textAlign: TextAlign.center,
                  controller: stato.controllerCategoria,
                ),
                TextField(
                  decoration: InputDecoration(hintText: 'componenti'),
                  textAlign: TextAlign.center,
                  controller: stato.controllerComponenti,
                ),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          var lettoreNome = stato.controllerNome.text;
                          var lettoreProvenienza =
                              stato.controllerProvenienza.text;
                          var lettoreCategoria = stato.controllerCategoria.text;
                          var lettoreComponenti =
                              stato.controllerComponenti.text;
                          Musicista musicista = Musicista(
                            lettoreNome,
                            stato.valoreCheckBox,
                            lettoreProvenienza,
                            lettoreCategoria,
                            int.parse(lettoreComponenti),
                          );
                          stato.aggiungiMusicista(musicista);
                          Navigator.pop(context);
                        },
                        child: Text('add'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
