class Product {
  final String id;
  final String name;
  final String imageUrl;
  final String category;
  final String
  temuLink; // placeholder for now — real affiliate links come later

  const Product({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.category,
    required this.temuLink,
  });
}

// Placeholder product data — swap with real product list once client provides it
final List<Product> placeholderProducts = [
  Product(
    id: '1',
    name: 'Aura-Link Pro Wireless Headphones',
    imageUrl: 'https://via.placeholder.com/400x400.png?text=Headphones',
    category: 'Tech',
    temuLink: 'https://www.temu.com',
  ),
  Product(
    id: '2',
    name: 'Stylist Eco-Canvas Backpack',
    imageUrl: 'https://via.placeholder.com/400x400.png?text=Backpack',
    category: 'Fashion',
    temuLink: 'https://www.temu.com',
  ),
  Product(
    id: '3',
    name: 'Precision Chronograph Watch',
    imageUrl: 'https://via.placeholder.com/400x400.png?text=Watch',
    category: 'Fashion',
    temuLink: 'https://www.temu.com',
  ),
  Product(
    id: '4',
    name: 'Smart Home Control Hub',
    imageUrl: 'https://via.placeholder.com/400x400.png?text=Smart+Hub',
    category: 'Home',
    temuLink: 'https://www.temu.com',
  ),
  Product(
    id: '5',
    name: 'Modern Ceramic Vase',
    imageUrl: 'https://via.placeholder.com/400x400.png?text=Vase',
    category: 'Home',
    temuLink: 'https://www.temu.com',
  ),
  Product(
    id: '6',
    name: 'Rario & Beauty Headphones',
    imageUrl: 'https://via.placeholder.com/400x400.png?text=Beauty',
    category: 'Beauty',
    temuLink: 'https://www.temu.com',
  ),
];
