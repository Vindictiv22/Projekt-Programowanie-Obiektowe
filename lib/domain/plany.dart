import 'cwiczenia.dart';
import 'wyjatki.dart';

class Plan {
  String _nazwa;
  List<Cwiczenie> _cwiczenia = [];
  Plan(this._nazwa, this._cwiczenia){
    if (_nazwa.trim().isEmpty) {
      throw BlednaNazwa();
    }
  }
  String get nazwa => _nazwa;
  int get liczba_cwiczen => _cwiczenia.length;
  List<Cwiczenie> get cwiczenia => List.unmodifiable(_cwiczenia);
  void add(Cwiczenie c){_cwiczenia.add(c);}
  void remove(Cwiczenie c){_cwiczenia.remove(c);}
}