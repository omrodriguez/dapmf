import 'package:flutter/foundation.dart';

class EstadoApp extends ChangeNotifier {
  bool _temaNaranja = false;

  void setTemaNaranja(bool temaNaranja) {
    _temaNaranja = temaNaranja;
    notifyListeners();
  }

  bool isTemaNaranja() {return _temaNaranja;}
}
