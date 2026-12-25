import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widgets/info_row.dart';
import '../widgets/network_image_box.dart';
import '../widgets/rating_badge.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final imageUrl =
    product.images.isNotEmpty ? product.images.first : product.thumbnail;

    return Scaffold(
      appBar: AppBar(title: Text(product.title, overflow: TextOverflow.ellipsis)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'product-${product.id}',
              child: Container(
                height: 280,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: NetworkImageBox(url: imageUrl, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              product.title,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                RatingBadge(rating: product.rating, size: 16),
              ],
            ),
            const Divider(height: 28),
            Text('Description', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(product.description),
            const Divider(height: 28),
            InfoRow(icon: Icons.sell_outlined, label: 'Brand', value: product.brand),
            InfoRow(
                icon: Icons.inventory_2_outlined,
                label: 'Stock',
                value: '${product.stock} available'),
            InfoRow(
                icon: Icons.rate_review_outlined,
                label: 'Reviews',
                value: '${product.reviewsCount}'),
          ],
        ),
      ),
    );
  }
}
