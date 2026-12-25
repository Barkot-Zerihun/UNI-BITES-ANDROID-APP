import 'package:flutter/material.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.emoji,
    required this.color,
    this.isPopular = false,
    this.isVegetarian = false,
  });
  final String id, name, description, category, emoji;
  final double price;
  final Color color;
  final bool isPopular, isVegetarian;
}

const products = <Product>[
  Product(
    id: 'wrap',
    name: 'Crispy chicken wrap',
    description: 'Crispy chicken, slaw, herb yoghurt',
    price: 7.50,
    category: 'Popular',
    emoji: '🌯',
    color: Color(0xFFFFE7C8),
    isPopular: true,
  ),
  Product(
    id: 'grain-bowl',
    name: 'Avocado grain bowl',
    description: 'Brown rice, avocado, greens, tahini',
    price: 8.25,
    category: 'Bowls',
    emoji: '🥑',
    color: Color(0xFFDDEBD5),
    isVegetarian: true,
    isPopular: true,
  ),
  Product(
    id: 'pasta',
    name: 'Pesto pasta',
    description: 'Basil pesto, parmesan, toasted seeds',
    price: 7.00,
    category: 'Mains',
    emoji: '🍝',
    color: Color(0xFFF4E3A9),
    isVegetarian: true,
  ),
  Product(
    id: 'yoghurt',
    name: 'Berry yoghurt pot',
    description: 'Greek yoghurt, berries, oat crunch',
    price: 4.25,
    category: 'Snacks',
    emoji: '🫐',
    color: Color(0xFFE8DDF2),
    isVegetarian: true,
  ),
  Product(
    id: 'flatbread',
    name: 'Halloumi flatbread',
    description: 'Grilled halloumi, tomato, mint',
    price: 7.75,
    category: 'Mains',
    emoji: '🥙',
    color: Color(0xFFF7D9CC),
    isVegetarian: true,
  ),
  Product(
    id: 'matcha',
    name: 'Iced matcha latte',
    description: 'Ceremonial matcha, oat milk, ice',
    price: 4.50,
    category: 'Drinks',
    emoji: '🍵',
    color: Color(0xFFDCE9D6),
    isVegetarian: true,
  ),
  Product(
    id: 'cookie',
    name: 'Chocolate oat cookie',
    description: 'Baked fresh on campus every morning',
    price: 2.75,
    category: 'Snacks',
    emoji: '🍪',
    color: Color(0xFFF1D7C2),
    isVegetarian: true,
  ),
  Product(
    id: 'lemonade',
    name: 'Fresh lemonade',
    description: 'Lemon, mint, a little sparkle',
    price: 3.25,
    category: 'Drinks',
    emoji: '🍋',
    color: Color(0xFFFFF0B8),
    isVegetarian: true,
  ),
];
