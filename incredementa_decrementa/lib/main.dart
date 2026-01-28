import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(Principale());
}

class StatoApplicazione extends ChangeNotifier {
  int valore = 0;

  incrementa() {
    valore++;
    notifyListeners();
  }

  decrementa() {
    valore--;
    notifyListeners();
  }
}

class Principale extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StatoApplicazione(),
      child: MaterialApp(home: SchermataPrincipale()),
    );
  }
}

void cambiaPagina(BuildContext context) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) {
        var stato = context.watch<StatoApplicazione>();
        return Scaffold(
          appBar: AppBar(title: const Text('Scegli operazione')),
          body: Container(
            alignment: Alignment.center,
            color: const Color.fromARGB(255, 238, 205, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  textAlign: TextAlign.center,
                  "incrementa o decrementa e\npoi torna indietro",
                ),
                Container(
                  margin: EdgeInsets.only(top: 20),
                  child: ElevatedButton(
                    onPressed: () {
                      stato.incrementa();
                      Navigator.pop(context);
                    },
                    child: const Text('incrementa e chiudi'),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 20),
                  child: ElevatedButton(
                    onPressed: () {
                      stato.decrementa();
                      Navigator.pop(context);
                    },
                    child: const Text('decrementa e chiudi'),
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

class SchermataPrincipale extends StatelessWidget {
  final controllerNumero = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var stato = context.watch<StatoApplicazione>();

    return Scaffold(
      appBar: AppBar(title: Text("multipagina")),
      body: Center(
        child: Column(
          children: [
            Text('${stato.valore}', style: TextStyle(fontSize: 70)),
            Container(
              margin: EdgeInsets.only(top: 20),
              child: ElevatedButton(
                onPressed: () {
                  stato.valore = stato.valore;
                  cambiaPagina(context);
                },
                child: const Text('incrementa o decrementa'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
