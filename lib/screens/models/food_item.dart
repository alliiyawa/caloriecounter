import 'dart:io';

class FoodItem {
  final String name;
  final int calories;
  final File image;

  FoodItem({
    required this.name,
    required this.calories,
    required this.image,
  });
}