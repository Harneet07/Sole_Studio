// lib/models/shoe_model.dart

class Shoe {
  final String id;
  final String name;
  final String brand;
  final String description;
  final double price;
  final double originalPrice;
  final List<String> images;
  final List<String> sizes;
  final List<String> colors;
  final String category;
  final double rating;
  final int reviews;
  final bool isNew;
  final bool isFeatured;
  final String tag;

  Shoe({
    required this.id,
    required this.name,
    required this.brand,
    required this.description,
    required this.price,
    required this.originalPrice,
    required this.images,
    required this.sizes,
    required this.colors,
    required this.category,
    required this.rating,
    required this.reviews,
    this.isNew = false,
    this.isFeatured = false,
    this.tag = '',
  });

  bool get isOnSale => originalPrice > price;
  int get discountPercent =>
      isOnSale ? ((originalPrice - price) / originalPrice * 100).round() : 0;

  factory Shoe.fromCsv(List<dynamic> row) {
    return Shoe(
      id: row[0].toString(),
      name: row[1].toString(),
      brand: row[2].toString(),
      description: row[3].toString(),
      price: double.tryParse(row[4].toString().replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0,
      originalPrice: double.tryParse(row[5].toString().replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0,
      images: row[6].toString().split('|').where((s) => s.isNotEmpty).toList(),
      sizes: row[7].toString().split('|').where((s) => s.isNotEmpty).toList(),
      colors: row[8].toString().split('|').where((s) => s.isNotEmpty).toList(),
      category: row[9].toString(),
      rating: double.tryParse(row[10].toString()) ?? 0.0,
      reviews: int.tryParse(row[11].toString()) ?? 0,
      isNew: row[12].toString().toLowerCase() == 'true',
      isFeatured: row[13].toString().toLowerCase() == 'true',
      tag: row[14].toString(),
    );
  }
}

class CartItem {
  final Shoe shoe;
  final String selectedSize;
  final String selectedColor;
  int quantity;

  CartItem({
    required this.shoe,
    required this.selectedSize,
    required this.selectedColor,
    this.quantity = 1,
  });
}
