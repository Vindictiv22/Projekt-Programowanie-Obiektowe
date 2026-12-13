import 'package:material_ui/material_ui.dart';

class BlednyCiezar implements Exception {
  @override
  String toString(){
    return "wpisz dodatni ciezar";
  }
}

class BlednyCzas implements Exception {
  @override
  String toString(){
    return "wpisz dodatni ciezar";
  }
}

class BledneSerie implements Exception {
  @override
  String toString(){
    return "wpisz dodatnia liczbe serii";
  }
}

class BlednePowtorzenia implements Exception {
  @override
  String toString(){
    return "wpisz dodatnia liczbe powtorzen";
  }
}

class BlednaNazwa implements Exception {
  @override
  String toString(){
    return "brak nazwy ćwiczenia";
  }
}
