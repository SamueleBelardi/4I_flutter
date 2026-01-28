import 'package:flutter/material.dart';

class Fiore{
  String nome;
  int quantita;
  int prezzo;
  int inizioFioritura;
  int fineFioritura;
  bool verde;
  Image immagine;
  Color colorePianta;
  String descrizione;
  
  Fiore(this.nome,this.inizioFioritura,this.fineFioritura,this.colorePianta,this.prezzo,this.quantita,this.verde,this.immagine,this.descrizione);
  
  int totale(){
    return prezzo*quantita;
  }
}
class StatoVivaio extends ChangeNotifier {
  int piantaScelta=0;
  List<Fiore> elencoFioriDisponibili=[
    Fiore("Primula",2,4,const Color.fromARGB(255, 172, 170, 159),2,0, false, Image.asset("risorse/immagini/primula.jpeg"),"La primula è una pianta erbacea perenne che fiorisce in primavera. I suoi fiori sono colorati e vivaci, e possono essere gialli, arancioni, rosa, viola o bianchi. La primula ama i luoghi semi-ombreggiati e il terreno umido."),
    Fiore("Narciso",4,4,Colors.white,2,0,false,Image.asset("risorse/immagini/narciso.jpeg"),"Il narciso è una pianta erbacea perenne che fiorisce in primavera. I suoi fiori sono a forma di tromba, e possono essere gialli, bianchi o arancioni. Il narciso ama i luoghi soleggiati e il terreno ben drenato."),
    Fiore("Viola",2,4,Colors.purple,1,0,false,Image.asset("risorse/immagini/viola.jpeg"),"La viola è una pianta erbacea perenne che fiorisce in primavera. I suoi fiori sono piccoli e delicati, e possono essere di vari colori, tra cui blu, viola, giallo, arancione e bianco. La viola ama i luoghi semi-ombreggiati e il terreno umido."),
    Fiore("Ranuncolo",2,4,Colors.orange,3,0,false,Image.asset("risorse/immagini/ranuncolo.jpeg"),"Il ranuncolo è una pianta erbacea perenne che fiorisce in primavera. I suoi fiori sono delicati e profumati, e possono essere di vari colori, tra cui bianco, giallo, rosa, viola e rosso. Il ranuncolo ama i luoghi semi-ombreggiati e il terreno umido."),
    Fiore("Margherita",5,9,Colors.white, 3,0,false, Image.asset("risorse/immagini/margherita.jpeg"),"La margherita è una pianta erbacea perenne che fiorisce in primavera e in estate. I suoi fiori sono piccoli e delicati, e possono essere di vari colori, tra cui bianco, giallo e rosa. La margherita ama i luoghi soleggiati e il terreno ben drenato."),
    Fiore("Rosa",5,9,Colors.red,12,0, false,Image.asset("risorse/immagini/rosa.jpeg"),"La rosa è una pianta erbacea perenne che fiorisce in primavera, in estate e in autunno. I suoi fiori sono eleganti e profumati, e possono essere di vari colori, tra cui rosso, rosa, bianco, giallo e viola. La rosa ama i luoghi soleggiati e il terreno ben drenato."),
    Fiore("Lavanda",5,7,Colors.purple,3,0,false,Image.asset("risorse/immagini/lavanda.jpeg"),"La lavanda è una pianta erbacea perenne che fiorisce in estate. I suoi fiori sono piccoli e profumati, e sono di colore viola. La lavanda ama i luoghi soleggiati e il terreno ben drenato."),
    Fiore("Aster",6,9, Colors.purple,2,0,false,Image.asset("risorse/immagini/aster.jpeg"),"L'aster è una pianta erbacea perenne che fiorisce in estate e in autunno. I suoi fiori sono colorati e vivaci, e possono essere di vari colori, tra cui bianco, giallo, rosa, viola e rosso. L'aster ama i luoghi soleggiati e il terreno ben drenato."),
    Fiore("Agapanto",6,8,Colors.blue,8,0,false,Image.asset("risorse/immagini/agapanto.jpeg"),"L'agapanto è una pianta perenne bulbosa che produce grandi fiori a forma di stella in estate. I fiori sono disponibili in una varietà di colori, tra cui blu, viola, bianco e rosa. L'agapanto ama i luoghi soleggiati e il terreno ben drenato."),
    Fiore("Dalia",7,9,Colors.red,7,0,false,Image.asset("risorse/immagini/dalia.jpeg"),"La dalia è una pianta erbacea perenne che produce grandi fiori colorati in estate. I fiori sono disponibili in una varietà di forme e dimensioni, e possono essere di vari colori, tra cui rosso, rosa, giallo, bianco e viola. Le dalie amano i luoghi soleggiati e il terreno ben drenato."),
    Fiore("Crisantemo",9,9,Colors.white,2,0,false,Image.asset("risorse/immagini/crisantemo.jpeg"),"Il crisantemo è una pianta erbacea perenne che produce fiori colorati in autunno. I fiori sono disponibili in una varietà di forme e dimensioni, e possono essere di vari colori, tra cui giallo, bianco, rosa, viola e rosso. I crisantemi amano i luoghi soleggiati e il terreno ben drenato."),
    Fiore("Pino mugo",-1,-1,Colors.green,15,0,true,Image.asset("risorse/immagini/pino-mugo.jpeg"),"Il pino mugo è un arbusto sempreverde che produce aghi duri e pungenti. I rami sono fitti e formano una forma arrotondata. Il pino mugo ama i luoghi soleggiati e il terreno ben drenato."),
    Fiore("Ginepro",-1,-1,Colors.green,15,0,true,Image.asset("risorse/immagini/ginepro.jpeg"),"Il ginepro è un arbusto o un albero sempreverde che produce aghi duri e pungenti. I rami sono spessi e formano una forma piramidale. Il ginepro ama i luoghi soleggiati e il terreno ben drenato.")
  ];
  List<Fiore> elencoScelte=[];

  void aggiungiAgliScelti(Fiore fiori) {
    elencoFioriDisponibili.remove(fiori);
    elencoScelte.add(fiori);
    notifyListeners();
  }
  void rimuoviDagliScelti(Fiore fiore) {
    elencoFioriDisponibili.add(fiore);
    elencoScelte.remove(fiore);
    notifyListeners();
  }
  
  void quantita(Fiore fiore){
    fiore.quantita=fiore.quantita+1;
    notifyListeners();
  }

  String fioritura(int mese){
    String fioritura="gennaio";
    switch(mese){
      case -1: 
      fioritura="sempreverde";
      case 1:
      fioritura="febbraio";
      case 2:
      fioritura="marzo";
      case 3:
      fioritura="aprile";
      case 4:
      fioritura="maggio";
      case 5:
      fioritura="giugno";
      case 6:
      fioritura="luglio";
      case 7:
      fioritura="agosto";
      case 8:
      fioritura="settembre";
      case 9:
      fioritura="ottobre";
      case 10:
      fioritura="novembre";
      case 11:
      fioritura="dicembre";
    }
    return fioritura;
  }
  

  int totaleCarrello(){
    int totCarrello=0;
    for(int i=0; i<elencoScelte.length;i++){
      totCarrello=totCarrello+elencoScelte[i].totale();
    }
    return totCarrello;
  }

  bool bilanciata(){
    bool sempreverde = false;
    bool pianta = false;
    bool bilanciato = false;
    
    for(int i=0; i<elencoScelte.length;i++){
      if(elencoScelte[i].inizioFioritura == -1) {
        sempreverde = true;
      } else {
        pianta = true;
      }
    }
    if(sempreverde && pianta == true) {
        bilanciato = true;
      } 
    return bilanciato;
  }

  List<String> mesiFioriti(){
    List<String> mesi = [
      'gennaio',
      'febbraio',
      'marzo',
      'aprile',
      'maggio',
      'giugno',
      'luglio',
      'agosto',
      'settembre',
      'ottobre',
      'novembre',
      'dicembre',
    ];

    List<String> mesiFioritiAiuola = [];
    List<bool> mesiPresenti = [false, false, false, false, false, false, false, false, false, false, false, false,];

    for (int i = 0; i < elencoScelte.length; i++) {
      if (elencoScelte[i].inizioFioritura != -1) {
        int meseIniziale = elencoScelte[i].inizioFioritura;
        int meseFinale = elencoScelte[i].fineFioritura;

        for(int m = meseIniziale; m <= meseFinale; m++) {
          mesiPresenti[m] = true;
        }
      }
    }
    // Trasformo i booleani in mesi
    for(int i = 0; i < mesiPresenti.length; i++) {
      if(mesiPresenti[i]) {
        mesiFioritiAiuola.add(mesi[i]);
      }
    }
    return mesiFioritiAiuola;
  }
}
