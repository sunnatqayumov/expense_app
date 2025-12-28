import 'package:flutter/material.dart';

class Category {
  final String name;
  final Color color;

  const Category(this.name, this.color);
}

const categories = [
  Category("Food", Colors.orange),
  Category("Transport", Colors.blue),
  Category("Shopping", Colors.purple),
  Category("Other", Colors.grey),
];