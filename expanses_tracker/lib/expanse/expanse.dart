import 'package:flutter/material.dart';
enum Category { travel, food, leisure, work }

Map<String,IconData> categoryIcons= {
  Category.travel.name:Icons.travel_explore,
  Category.food.name:Icons.food_bank,
  Category.leisure.name:Icons.movie,
  Category.work.name:Icons.work,
};
class Expense {
  const Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id =title+amount;

  final String id;
  final String title;
  final String amount;
  final DateTime date;
  final String category;
}
