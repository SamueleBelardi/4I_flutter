import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import "dart:math";

void main() {
  runApp(Doppio());
}

class StatoMemory extends ChangeNotifier {
  int contatore = 0;
  List<int> uscito = [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5];
  List<bool?> cartaGirata = List.filled(12, false);
  List<AssetImage> immagini = [
    AssetImage("risorse/foto/iis.png"),
    AssetImage("risorse/foto/images.jpg"),
    AssetImage("risorse/foto/nuvola.png"),
    AssetImage("risorse/foto/pescePalla.png"),
    AssetImage("risorse/foto/rocca.jpeg"),
    AssetImage("risorse/foto/sole.png"),
  ];

  var sfondo = AssetImage("risorse/foto/sfondoCarta.jpeg");

  StatoMemory() {
    var rng = Random();
    for (int i = 0; i < uscito.length; i++) {
      int numeroEstratto = rng.nextInt(uscito.length);
      int x = uscito[i];
      uscito[i] = uscito[numeroEstratto];
      uscito[numeroEstratto] = x;
    }
    contatore++;
  }

  void girato(int posto) {
    cartaGirata[posto] = true;
    notifyListeners();
  }

  AssetImage immagine(int posto) {
    if (cartaGirata[posto] == true) {
      return immagini[uscito[posto]];
    } else {
      return sfondo;
    }
  }

  ButtonStyle coloreSfondo(int posto) {
    if (cartaGirata[posto] == false) {
      final sp = ElevatedButton.styleFrom(
        padding: EdgeInsets.all(8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        backgroundColor: Colors.amber,
      );
      return sp;
    } else {
      final sp = ElevatedButton.styleFrom(
        padding: EdgeInsets.all(8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        backgroundColor: Colors.green,
      );
      return sp;
    }
  }
}

class Doppio extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StatoMemory(),
      child: MaterialApp(home: SchermataPrincipale()),
    );
  }
}

class SchermataPrincipale extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var stato = context.watch<StatoMemory>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: Text('memory')),
      body: GridView.count(
        crossAxisCount: 4,
        padding: const EdgeInsets.all(20.0),
        children: [
          ElevatedButton(
            style: stato.coloreSfondo(0),
            onPressed: () {
              stato.girato(0);
            },
            child: Image(image: stato.immagine(0)),
          ),

          ElevatedButton(
            style: stato.coloreSfondo(1),
            onPressed: () {
              stato.girato(1);
            },
            child: Image(image: stato.immagine(1)),
          ),

          ElevatedButton(
            style: stato.coloreSfondo(2),
            onPressed: () {
              stato.girato(2);
            },
            child: Image(image: stato.immagine(2)),
          ),

          ElevatedButton(
            style: stato.coloreSfondo(3),
            onPressed: () {
              stato.girato(3);
            },
            child: Image(image: stato.immagine(3)),
          ),

          ElevatedButton(
            style: stato.coloreSfondo(4),
            onPressed: () {
              stato.girato(4);
            },
            child: Image(image: stato.immagine(4)),
          ),

          ElevatedButton(
            style: stato.coloreSfondo(5),
            onPressed: () {
              stato.girato(5);
            },
            child: Image(image: stato.immagine(5)),
          ),

          ElevatedButton(
            style: stato.coloreSfondo(6),
            onPressed: () {
              stato.girato(6);
            },
            child: Image(image: stato.immagine(6)),
          ),

          ElevatedButton(
            style: stato.coloreSfondo(7),
            onPressed: () {
              stato.girato(7);
            },
            child: Image(image: stato.immagine(7)),
          ),

          ElevatedButton(
            style: stato.coloreSfondo(8),
            onPressed: () {
              stato.girato(8);
            },
            child: Image(image: stato.immagine(8)),
          ),

          ElevatedButton(
            style: stato.coloreSfondo(9),
            onPressed: () {
              stato.girato(9);
            },
            child: Image(image: stato.immagine(9)),
          ),

          ElevatedButton(
            style: stato.coloreSfondo(10),
            onPressed: () {
              stato.girato(10);
            },
            child: Image(image: stato.immagine(10)),
          ),

          ElevatedButton(
            style: stato.coloreSfondo(11),
            onPressed: () {
              stato.girato(11);
            },
            child: Image(image: stato.immagine(11)),
          ),
        ],
      ),
    );
  }
}
