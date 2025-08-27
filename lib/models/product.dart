import 'package:frappuccino/models/category.dart';

class Product {
  final String name;
  final String subtitle;
  final double price;
  final String imgUrl;
  final List<CategoryModel> categorie;

  Product({
    required this.name,
    required this.subtitle,
    required this.price,
    required this.imgUrl,
    required this.categorie
  });
}

List<Product> productList = [
  Product(
    name: "Caramel",
    subtitle: "Frappuccino",
    price: 30.00,
    imgUrl: "assets/image/frapp1.png",
    categorie: [categories[1]]
  ),
  Product(
    name: "Chocolate",
    subtitle: "Frappuccino",
    price: 31.00,
    imgUrl: "assets/image/frapp1.png",
    categorie: [categories[1]]
  ),
  Product(
    name: "Starbucks",
    subtitle: "Frappuccino",
    price: 29.88,
    imgUrl: "assets/image/frapp1.png",
    categorie: [categories[1]]
  ),
  Product(
    name: "Vanilla",
    subtitle: "Frappuccino",
    price: 32.50,
    imgUrl: "assets/image/frapp1.png",
    categorie: [categories[1]]
  ),
  Product(
    name: "Mocha",
    subtitle: "Frappuccino",
    price: 28.75,
    imgUrl: "assets/image/frapp1.png",
    categorie: [categories[1]]
  ),
   Product(
    name: "Caramel",
    subtitle: "Cappuccino",
    price: 10.20,
    imgUrl: "assets/image/frapp1.png",
    categorie: [categories[0]],
  ),
];
