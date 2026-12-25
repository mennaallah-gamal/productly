
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:productly/models/product_model.dart';
import 'package:productly/screens/product_details_screen.dart';

void main() {
  testWidgets('Product details screen displays selected product',
      (WidgetTester tester) async {
    const product = ProductModel(
      id: 1,
      title: 'Test Product',
      description: 'Product Description',
      price: 99.99,
      rating: 4.5,
      stock: 10,
      brand: 'Test Brand',
      thumbnail: '',
      images: [],
      reviewsCount: 5,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: ProductDetailsScreen(product: product),
      ),
    );

    expect(find.text('Test Product'), findsOneWidget);
    expect(find.text('Product Description'), findsOneWidget);
    expect(find.text('Test Brand'), findsOneWidget);
    expect(find.text('10 available'), findsOneWidget);
    expect(find.text('5'), findsOneWidget);
  });
}
