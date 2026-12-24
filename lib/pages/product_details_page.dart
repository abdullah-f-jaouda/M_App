import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/products_provider.dart';
import '../widgets/product_image.dart';
import '../widgets/request_error.dart';

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({super.key, required this.id});
  final int id;
  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<ProductsProvider>().loadDetails(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ProductsProvider>();
    final product = state.selectedProduct;
    return Scaffold(
      appBar: AppBar(title: Text('product_details'.tr())),
      body:
          state.detailsLoading ||
              (product == null && state.detailsError == null)
          ? const Center(child: CircularProgressIndicator())
          : state.detailsError != null
          ? RequestError(onRetry: () => state.loadDetails(widget.id))
          : product == null
          ? const SizedBox.shrink()
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: SizedBox(
                    height: 300,
                    child: ProductImage(url: product.thumbnail),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  product.title,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(
                  product.formattedPrice,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: Theme.of(context).colorScheme.primary),
                ),
                const SizedBox(height: 18),
                Text(
                  product.description,
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(height: 1.6),
                ),
              ],
            ),
    );
  }
}
