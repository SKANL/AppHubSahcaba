/// Modelo que representa un producto en la tienda Shrine
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
  });

  /// Método de conveniencia para crear productos de prueba
  static List<Product> getSampleProducts() {
    return [
      const Product(
        id: '1',
        name: 'Vagabond sack',
        description: 'Perfect for day trips',
        price: 120.0,
        imageUrl: 'https://i.imgur.com/qNOjJje.jpeg',
        category: 'Accessories',
      ),
      const Product(
        id: '2',
        name: 'Stella sunglasses',
        description: 'UV protection included',
        price: 58.0,
        imageUrl: 'https://i.imgur.com/qNOjJje.jpeg',
        category: 'Accessories',
      ),
      const Product(
        id: '3',
        name: 'Whitney belt',
        description: 'Genuine leather',
        price: 35.0,
        imageUrl: 'https://i.imgur.com/qNOjJje.jpeg',
        category: 'Accessories',
      ),
      const Product(
        id: '4',
        name: 'Garden strand',
        description: 'Natural fiber',
        price: 98.0,
        imageUrl: 'https://i.imgur.com/qNOjJje.jpeg',
        category: 'Home',
      ),
      const Product(
        id: '5',
        name: 'Strut earrings',
        description: 'Sterling silver',
        price: 34.0,
        imageUrl: 'https://i.imgur.com/qNOjJje.jpeg',
        category: 'Accessories',
      ),
      const Product(
        id: '6',
        name: 'Varsity socks',
        description: 'Cotton blend',
        price: 12.0,
        imageUrl: 'https://i.imgur.com/qNOjJje.jpeg',
        category: 'Apparel',
      ),
      const Product(
        id: '7',
        name: 'Weave keyring',
        description: 'Handmade',
        price: 16.0,
        imageUrl: 'https://i.imgur.com/qNOjJje.jpeg',
        category: 'Accessories',
      ),
      const Product(
        id: '8',
        name: 'Gatsby hat',
        description: 'Wool felt',
        price: 40.0,
        imageUrl: 'https://i.imgur.com/qNOjJje.jpeg',
        category: 'Apparel',
      ),
      const Product(
        id: '9',
        name: 'Shrug bag',
        description: 'Canvas material',
        price: 198.0,
        imageUrl: 'https://i.imgur.com/qNOjJje.jpeg',
        category: 'Accessories',
      ),
    ];
  }
}
