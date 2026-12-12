import 'package:material_ui/material_ui.dart';
import 'domain/cwiczenia.dart';
import 'screens/ekran_tworzy_plan.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        fontFamily: 'Times New Roman', 
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 21, 40, 97)),
        elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(foregroundColor: Color.fromARGB(255, 21, 40, 97)))),
      
      home: const MyHomePage(title: "Planer Treningów"),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }
  void _decrementCounter() {
    setState(() {
      _counter--;
    });    
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(title: const Text('Planer Treningów')),
      body: Center(
        // 2. ELEMENT DO KLIKNIĘCIA (np. przycisk)
        child: Row( //-----------------------------------------dodawanie planu
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(fixedSize: Size(60, 60), shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20))),
              onPressed: () {
                // 3. ZMIANA NA DRUGI EKRAN PO KLIKNIĘCIU:
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TworzyPlan(),
                  ),
                );
              },
              child: Icon(Icons.add),
            ),
            const Text('  Dodaj plan treningowy', style: TextStyle(fontSize: 18),),

          ],
        ),
      ),
    );
  }
}
