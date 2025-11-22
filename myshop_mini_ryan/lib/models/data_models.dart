import 'package:flutter/material.dart';

// Model Kategori
class Category {
  final String id;
  final String title;
  final IconData icon;
  final Color color;

  Category({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
  });
}

// Model Produk
class Product {
  final String id;
  final String categoryId;
  final String name;
  final int price;
  final IconData icon;
  final String description;

  Product({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.price,
    required this.icon,
    required this.description,
  });
}

final List<Category> dummyCategories = [
  Category(
    id: 'c1',
    title: 'Jersey Bola',
    icon: Icons.checkroom,
    color: Colors.redAccent,
  ),
  Category(
    id: 'c2',
    title: 'Sepatu Bola',
    icon: Icons.sports_soccer,
    color: Colors.blueAccent,
  ),
  Category(
    id: 'c3',
    title: 'Aksesoris',
    icon: Icons.backpack,
    color: Colors.green,
  ),
  Category(
    id: 'c4',
    title: 'Bola',
    icon: Icons.sports_baseball,
    color: Colors.orange,
  ),
];

final List<Product> dummyProducts = [
  Product(
    id: 'p1',
    categoryId: 'c1',
    name: 'Jersey Timnas Home',
    price: 750000,
    icon: Icons.security,
    description:
        'Jersey kandang Timnas Indonesia terbaru. Bahan breathable dan nyaman dipakai saat bertanding.',
  ),
  Product(
    id: 'p2',
    categoryId: 'c1',
    name: 'Jersey MU Home',
    price: 1200000,
    icon: Icons.shield,
    description:
        'Jersey Manchester United musim terbaru. Warna merah ikonik dengan detail kerah yang elegan.',
  ),
  Product(
    id: 'p3',
    categoryId: 'c1',
    name: 'Jersey Madrid Away',
    price: 1150000,
    icon: Icons.shield_moon,
    description:
        'Jersey tandang Real Madrid. Desain elegan dengan warna yang berani untuk sang juara Eropa.',
  ),

  // Kategori: Sepatu Bola
  Product(
    id: 'p4',
    categoryId: 'c2',
    name: 'Speed Mercurial',
    price: 2500000,
    icon: Icons.directions_run,
    description:
        'Sepatu bola dirancang untuk kecepatan. Ringan dan memberikan traksi maksimal di lapangan rumput.',
  ),
  Product(
    id: 'p5',
    categoryId: 'c2',
    name: 'Predator Control',
    price: 3000000,
    icon: Icons.do_not_step,
    description:
        'Kontrol bola sempurna dengan teknologi grip terbaru. Cocok untuk playmaker di lini tengah.',
  ),

  // Kategori: Aksesoris
  Product(
    id: 'p6',
    categoryId: 'c3',
    name: 'Kaos Kaki Panjang',
    price: 150000,
    icon: Icons.accessibility_new,
    description:
        'Kaos kaki sepakbola profesional, melindungi tulang kering dan nyaman di kulit.',
  ),

  // Kategori: Bola
  Product(
    id: 'p7',
    categoryId: 'c4',
    name: 'Pro Match Ball',
    price: 1800000,
    icon: Icons.sports_soccer,
    description:
        'Bola resmi pertandingan dengan sertifikasi FIFA Quality Pro. Aerodinamis dan stabil di udara.',
  ),
];
