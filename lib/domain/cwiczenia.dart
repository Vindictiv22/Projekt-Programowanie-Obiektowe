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
  double _ciezar;
  CwiczenieSilowe(String nazwa, int liczbaSerii, this._ciezar): super(nazwa, liczbaSerii){
    
    if (_ciezar<=0) {
      throw BlednyCiezar();
    }
  }
    double get ciezar =>_ciezar;
    @override String get opis => '$_liczbaSerii serie x $_ciezar kg';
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