import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(HelloWorld());
}

class Stato extends ChangeNotifier {}

class HelloWorld extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Stato(),
      child: MaterialApp(home: SchermataPrincipale()),
    );
  }
}

class SchermataPrincipale extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var statoApplicazione = context.watch<Stato>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Organizzazione'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            color: Colors.orange,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text('Cane', style: TextStyle(fontSize: 50))],
            ),
          ),
          Container(
            color: const Color.fromARGB(255, 8, 174, 14),
            height: 200, 
            child: Row(),
          ),

          Expanded( 
            child: Row(
              children: [
                Expanded( 
                  flex: 3, 
                  child: Container(
                    color: const Color.fromARGB(255, 81, 62, 55),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          color: const Color.fromARGB(203, 76, 2, 90),
                          alignment: Alignment.center,
                          height: 340, 
                          width: 180,
                          child: Text('3', style: TextStyle(fontSize: 50),),
                        ),
                      ],
                    )
                  ),
                ),
                Expanded( 
                  flex: 3,
                  child: Container(
                    color: Colors.amber,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          alignment: Alignment.center, 
                          height: 150,
                          width: 100,
                          color: Colors.green,
                          child: Text('9', style: TextStyle(fontSize: 50),),
                        ),
                        SizedBox(height: 50), 
                        Container(
                          height: 150,
                          width: 120,
                          alignment: Alignment.center,
                          color: Colors.green,
                          child: Text('27', style: TextStyle(fontSize: 50),),
                        )
                      ],
                    ),
                  )
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
