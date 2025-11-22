import 'package:flutter/material.dart';
import '../models/data_models.dart';
import 'product_detail.dart';

class ProductListScreen extends StatelessWidget {
  final Category category;
  const ProductListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final categoryProducts = dummyProducts
        .where((prod) => prod.categoryId == category.id)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category.title, style: TextStyle(color: category.color)),
        iconTheme: IconThemeData(color: category.color),
      ),
      body: categoryProducts.isEmpty
          ? const Center(child: Text("Belum ada produk di kategori ini!"))
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: GridView.builder(
                itemCount: categoryProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                ),
                itemBuilder: (context, index) => ProductItem(
                  product: categoryProducts[index],
                  color: category.color,
                ),
              ),
            ),
    );
  }
}

class ProductItem extends StatelessWidget {
  final Product product;
  final Color color;
  const ProductItem({super.key, required this.product, required this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ProductDetailScreen(product: product, color: color),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: Icon(product.icon, size: 80, color: color),
                ),
              ),
              const SizedBox(height: 10),

              Text(
                product.name,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontSize: 16),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 5),

              Text(
                "Rp ${product.price}",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
