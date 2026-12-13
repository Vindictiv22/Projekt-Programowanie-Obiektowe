import 'package:material_ui/material_ui.dart';
import '../domain/plany.dart';
import '../domain/cwiczenia.dart';
import '../domain/wyjatki.dart';
import '../main.dart';
class TworzyPlan extends StatefulWidget {
  const TworzyPlan({super.key});
  
  @override
  State<TworzyPlan> createState() => _TworzyPlanState();
    
}

class  _TworzyPlanState extends State<TworzyPlan>{
  final TextEditingController _nazwaPlanu =TextEditingController();
  final List<Cwiczenie> _cwiczenia = [];
  _otworzFormularzCwiczenia(){
   TextEditingController nazwa= TextEditingController(), serie= TextEditingController(), powtorzenia = TextEditingController(); 
   bool silowe = true;
   String? blad;
   showModalBottomSheet(context: context,isScrollControlled: true, builder: (context)
   {return StatefulBuilder(builder: (context, setModalState)
   {return Padding(
    padding:  EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 16, left: 16, right: 16, top: 16),
      child: Column(mainAxisSize: MainAxisSize.min, children:[
        SwitchListTile(value: silowe, onChanged: (bool nowaWartosc){setModalState(() { silowe = nowaWartosc; });},title: Text(silowe ? 'Ćwiczenie siłowe' : 'Ćwiczenie czasowe')),
        TextField(controller: nazwa, decoration: const InputDecoration(labelText: 'Nazwa', border: OutlineInputBorder())),
        TextField(controller: serie,keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Liczba Serii', border: OutlineInputBorder())),
        TextField(controller: powtorzenia,keyboardType: TextInputType.number, decoration:  InputDecoration(labelText: silowe ? 'Liczba powtórzeń' : 'Czas', border: OutlineInputBorder())),
        const SizedBox(height: 12),
        if (blad != null) Text(blad!, style: const TextStyle(color: Colors.red)),
        ElevatedButton(
            onPressed: () {try{
              if(silowe){
                CwiczenieSilowe noweS = CwiczenieSilowe(nazwa.text, int.tryParse(serie.text) ?? 0, int.tryParse(powtorzenia.text) ?? 0);
                _cwiczenia.add(noweS);
              }
              else{
                CwiczenieCzasowe noweC = CwiczenieCzasowe(nazwa.text, int.tryParse(serie.text) ?? 0, int.tryParse(powtorzenia.text) ?? 0);
                _cwiczenia.add(noweC);
              }
              setState(() {});
              Navigator.pop(context);
            }
            on BlednaNazwa{setModalState(() { blad = BlednaNazwa().toString(); });}
            on BlednePowtorzenia{setModalState(() { blad = BlednePowtorzenia().toString(); });}
            on BledneSerie{setModalState(() { blad = BledneSerie().toString(); });}
            on BlednyCiezar{setModalState(() { blad = BlednyCiezar().toString(); });}
            on BlednyCzas{setModalState(() { blad = BlednyCzas().toString(); });}
            },
            
            child: const Text('Dodaj Ćwiczenie'),
          ),
      ])
    );
    } );
    } );
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tworzenie Planu')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child:
          Column(children: [
          TextField(controller: _nazwaPlanu, decoration: const InputDecoration(labelText: 'Nazwa planu', border: OutlineInputBorder())),
          const SizedBox(height: 16),
          Expanded(child: ListView.builder(itemCount: _cwiczenia.length, itemBuilder: (context, index)
            {return Card(child: ListTile(title: Text(_cwiczenia[index].nazwa), subtitle: Text(_cwiczenia[index].opis),
            ),
          );})),

          Padding(
            padding: EdgeInsets.all(16.0),
            child: Row(children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(fixedSize: Size(60, 60), shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20))),
              onPressed: () {
                _otworzFormularzCwiczenia();
              },
              child: Icon(Icons.add),
            ),
            SizedBox(width: 20),
            Text("Dodaj ćwiczenie", style: TextStyle(fontSize: 16)),
          ],),
          ),

          ElevatedButton(
            onPressed: () {
              Plan nowy = Plan(_nazwaPlanu.text, _cwiczenia);
              // Powrót do poprzedniego ekranu:
              Navigator.pop(context, nowy);
            },
            child: const Text('Dodaj Plan'),
          ),
        ],)
      ),
    );
  }
}