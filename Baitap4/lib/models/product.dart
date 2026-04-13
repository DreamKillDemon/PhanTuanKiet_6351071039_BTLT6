class Product {
  final String name;
  final double price;
  final String description;

  const Product({
    required this.name,
    required this.price,
    this.description = 'None description here'
  });
}