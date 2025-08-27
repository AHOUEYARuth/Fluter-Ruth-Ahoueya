import 'package:flutter/material.dart';
class CategoryModel {
  final IconData icon;
  final String name;
  final double offsetX;
  final double offsetY;
  final double transformOffsetY;

  CategoryModel({
    required this.icon,
    required this.name,
    required this.offsetX,
    required this.offsetY,
    this.transformOffsetY = 0,
  });
}


List<CategoryModel> categories = [
    CategoryModel(
      icon: Icons.coffee,
      name: "HOT COFFEE",
      offsetX: 0,
      offsetY: -40,
      transformOffsetY: 0,
    ),
    CategoryModel(
      icon: Icons.coffee,
      name: "DRINKS",
      offsetX: 0,
      offsetY: -10,
      transformOffsetY: -35,
    ),
    CategoryModel(
      icon: Icons.coffee,
      name: "HOT TEAS",
      offsetX: 0,
      offsetY: -10,
      transformOffsetY: -35,
    ),
    CategoryModel(
      icon: Icons.coffee,
      name: "BAKERY",
      offsetX: 0,
      offsetY: -10,
      transformOffsetY: 0,
    ),
];

