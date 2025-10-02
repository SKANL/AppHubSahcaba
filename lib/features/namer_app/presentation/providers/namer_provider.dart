import 'package:english_words/english_words.dart';
import 'package:flutter/foundation.dart';

/// Provider que maneja el estado de la Namer App
class NamerProvider extends ChangeNotifier {
  WordPair _current = WordPair.random();
  final List<WordPair> _favorites = [];

  // Getters
  WordPair get current => _current;
  List<WordPair> get favorites => List.unmodifiable(_favorites);

  /// Genera una nueva palabra aleatoria
  void getNext() {
    _current = WordPair.random();
    notifyListeners();
  }

  /// Agrega o quita la palabra actual de favoritos
  void toggleFavorite() {
    if (_favorites.contains(_current)) {
      _favorites.remove(_current);
    } else {
      _favorites.add(_current);
    }
    notifyListeners();
  }

  /// Verifica si la palabra actual está en favoritos
  bool isFavorite(WordPair pair) {
    return _favorites.contains(pair);
  }

  /// Elimina una palabra específica de favoritos
  void removeFavorite(WordPair pair) {
    _favorites.remove(pair);
    notifyListeners();
  }
}
