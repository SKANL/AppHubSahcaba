import 'package:flutter/foundation.dart';
import 'package:sahcaba/features/shrine_store/models/product.dart';

/* Provider que maneja todo el estado de Shrine Store */
/// Siguiendo el patrón de NamerProvider: un solo provider por feature
class ShrineProvider extends ChangeNotifier {
  // ========================================================================
  // ESTADO DE UI
  // ========================================================================
  bool _showOptionsBar = false;
  String _searchQuery = '';
  
  // ========================================================================
  // ESTADO DE PRODUCTOS
  // ========================================================================
  final List<Product> _products = Product.getSampleProducts();
  String? _selectedCategory; // null = todas las categorías
  
  // ========================================================================
  // ESTADO DE AUTENTICACIÓN (integrado en el mismo provider)
  // ========================================================================
  bool _isAuthenticated = false;
  String? _user;
  
  // ========================================================================
  // GETTERS PÚBLICOS
  // ========================================================================
  
  // UI
  bool get showOptionsBar => _showOptionsBar;
  String get searchQuery => _searchQuery;
  
  // Products
  List<Product> get products => List.unmodifiable(_products);
  String? get selectedCategory => _selectedCategory;
  
  /// Obtiene lista de categorías únicas de los productos
  List<String> get categories {
    final categorySet = _products.map((p) => p.category).toSet();
    return categorySet.toList()..sort();
  }
  
  /// Obtiene productos filtrados por categoría seleccionada
  List<Product> get filteredProducts {
    if (_selectedCategory == null) {
      return List.unmodifiable(_products);
    }
    return List.unmodifiable(
      _products.where((p) => p.category == _selectedCategory).toList(),
    );
  }
  
  // Auth
  bool get isAuthenticated => _isAuthenticated;
  String? get user => _user;
  
  // ========================================================================
  // MÉTODOS DE NEGOCIO - UI
  // ========================================================================
  
  /// Alterna la visibilidad de la barra de opciones
  void toggleOptionsBar() {
    _showOptionsBar = !_showOptionsBar;
    notifyListeners();
  }
  
  /// Oculta la barra de opciones
  void hideOptionsBar() {
    _showOptionsBar = false;
    notifyListeners();
  }
  
  /// Actualiza el query de búsqueda
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
  
  /// Limpia el query de búsqueda
  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }
  
  /// Cambia la categoría seleccionada para filtrar productos
  void setCategory(String? category) {
    _selectedCategory = category;
    notifyListeners();
  }
  
  /// Limpia el filtro de categoría (muestra todos los productos)
  void clearCategoryFilter() {
    _selectedCategory = null;
    notifyListeners();
  }
  
  /// Acción de búsqueda
  void onSearchPressed() {
    debugPrint('Búsqueda: $_searchQuery');
  }
  
  // ========================================================================
  // MÉTODOS DE NEGOCIO - AUTENTICACIÓN
  // ========================================================================
  
  /// Simula un login. En una app real llamarías a un servicio o API
  Future<bool> login({required String username, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (username.isNotEmpty && password.isNotEmpty) {
      _isAuthenticated = true;
      _user = username;
      notifyListeners();
      return true;
    }
    return false;
  }
  
  /// Cierra la sesión del usuario
  void logout() {
    _isAuthenticated = false;
    _user = null;
    notifyListeners();
  }
}
