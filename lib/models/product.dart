//product categories
enum ProductCategory { coats, dresses, tops, bottoms, suits }

//product
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.category,
    required this.price,
    required this.images,
    required this.description,
    required this.descriptionAr,
  });

  final String id;
  final String name;
  final String nameAr;
  final ProductCategory category;
  final double price;
  final List<String> images;
  final String description;
  final String descriptionAr;

  static const sizes = ['XS', 'S', 'M', 'L', 'XL', 'XXL'];

  String get cover => images.first;
  String nameIn(bool arabic) => arabic ? nameAr : name;
  String descriptionIn(bool arabic) => arabic ? descriptionAr : description;
}
