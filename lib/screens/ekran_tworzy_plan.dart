import 'package:material_ui/material_ui.dart';
import '../domain/plany.dart';
import '../domain/cwiczenia.dart';
import '../domain/wyjatki.dart';

class TworzyPlan extends StatefulWidget {
  const TworzyPlan({super.key});
  
  @override
  State<TworzyPlan> createState() => _TworzyPlanState();
    
}

class  _TworzyPlanState extends State<TworzyPlan>{
  final TextEditingController _controller =TextEditingController();
  final List<Cwiczenie> _cwiczenia = [];
  _otworzFormularzCwiczenia(){
   TextEditingController nazwa= TextEditingController(), serie= TextEditingController(), wartosc = TextEditingController(); 
   bool silowe = true;
   showModalBottomSheet(context: context,isScrollControlled: true, builder: (context)
   {return StatefulBuilder(builder: (context, setModalState)
   {return Padding(
    padding:  EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 16, left: 16, right: 16, top: 16),
    child: Column(mainAxisSize: MainAxisSize.min, children:[
      SwitchListTile(value: silowe, onChanged: (bool nowaWartosc){setModalState(() { silowe = nowaWartosc; });},title: Text(silowe ? 'Ćwiczenie siłowe' : 'Ćwiczenie czasowe')),
      TextField(controller: nazwa, decoration: const InputDecoration(labelText: 'Nazwa', border: OutlineInputBorder())),
      TextField(controller: serie,keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Liczba Serii', border: OutlineInputBorder())),
      TextField(controller: wartosc,keyboardType: TextInputType.number, decoration:  InputDecoration(labelText: silowe ? 'Ciężar' : 'Czas', border: OutlineInputBorder())),
      const SizedBox(height: 12),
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
          TextField(controller: _controller, decoration: const InputDecoration(labelText: 'Nazwa planu', border: OutlineInputBorder())),
          const SizedBox(height: 16),
          Expanded(child: ListView.builder(itemCount: _cwiczenia.length, itemBuilder: (context, index)
            {return Card(child: ListTile(title: Text(_cwiczenia[index].nazwa), subtitle: Text(_cwiczenia[index].opis),
            ),
          );})),

          ElevatedButton(
              style: ElevatedButton.styleFrom(fixedSize: Size(60, 60), shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20))),
              onPressed: () {
                _otworzFormularzCwiczenia();
              },
              child: Icon(Icons.add),
            ),

          ElevatedButton(
            onPressed: () {
              // Powrót do poprzedniego ekranu:
              Navigator.pop(context);
            },
            child: const Text('Dodaj Plan'),
          ),
        ],)
      ),
    );
  }
}