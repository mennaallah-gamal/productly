import 'package:flutter/material.dart';

class NetworkImageBox extends StatelessWidget {
  final String url;
  final BoxFit fit;

  const NetworkImageBox({super.key, required this.url, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      errorBuilder: (_, __, ___) =>
      const Center(child: Icon(Icons.broken_image_outlined, size: 40)),
    );
  }
}
