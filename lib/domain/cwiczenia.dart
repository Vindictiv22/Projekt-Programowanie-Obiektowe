import 'wyjatki.dart';

abstract class Cwiczenie  {
  int _liczbaSerii;
  String _nazwa;
  Cwiczenie(this._nazwa, this._liczbaSerii){
    if (_liczbaSerii<=0) {
      throw BledneSerie();
    }
    if (_nazwa.trim().isEmpty) {
      throw BlednaNazwa();
    }
  }
  int get liczbaSerii => _liczbaSerii;
  String get nazwa => _nazwa;
  String get opis;
}

class CwiczenieSilowe extends Cwiczenie {
  final List<double> _ciezary = [];
  int _liczbaPowtorzen;
  CwiczenieSilowe(String nazwa, int liczbaSerii, this._liczbaPowtorzen): super(nazwa, liczbaSerii){
    
    if (_liczbaPowtorzen<=0) {
      throw BlednePowtorzenia();
    }
  }
  int get liczbaPowtorzen => _liczbaPowtorzen;
  List<double> get ciezar =>_ciezary;
  void addCiezar(double c) {
    if (c<=0) {
      throw BlednyCiezar();
    }
    _ciezary.add(c);
  }
  @override String get opis => '$_liczbaSerii serie x $_liczbaPowtorzen powtórzeń';
}

class CwiczenieCzasowe extends Cwiczenie {
  int _sekundy;
  CwiczenieCzasowe(String nazwa ,int liczbaSerii, this._sekundy): super(nazwa, liczbaSerii){
    if (_sekundy<=0) {
      throw BlednyCzas();
    }
  }
    int get czas =>_sekundy;
    @override String get opis => '$_liczbaSerii serie x $_sekundy sekund';
}