import 'package:flutter/material.dart';

import '../core/l10n/l10n_extension.dart';
import '../core/l10n/labels.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_fonts.dart';
import '../core/utils/price_format.dart';
import '../models/product.dart';
import '../widgets/favorite_button.dart';
import '../state/app_scope.dart';
import '../widgets/quantity_stepper.dart';

//product details
class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  int _image = 0;
  String? _size;
  int _quantity = 1;

  void _addToCart() {
    final size = _size;
    final messenger = ScaffoldMessenger.of(context);
    if (size == null) {
      messenger.showSnackBar(
        SnackBar(content: Text(context.l10n.chooseSizeFirst)),
      );
      return;
    }
    AppScope.of(context).cart.add(widget.product, size, _quantity);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            context.l10n.addedToCart(
              widget.product.nameIn(context.isArabic),
              size,
            ),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final l10n = context.l10n;
    final arabic = context.isArabic;
    return Scaffold(
      appBar: AppBar(
        title: Text(product.category.label(l10n)),
        actions: [
          FavoriteButton(productId: product.id),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          //main image
          Container(
            height: 340,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Hero(
              tag: product.id,
              child: Image.asset(product.images[_image], fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: 12),
          //gallery
          Row(
            children: [
              for (var i = 0; i < product.images.length; i++)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 10),
                  child: GestureDetector(
                    onTap: () => setState(() => _image = i),
                    child: Container(
                      width: 68,
                      height: 76,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: i == _image
                              ? AppColors.primary
                              : AppColors.cardBorder,
                          width: 1.5,
                        ),
                      ),
                      child: Image.asset(
                        product.images[i],
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            product.nameIn(arabic),
            style: const TextStyle(
              fontFamily: AppFonts.heading,
              fontFamilyFallback: AppFonts.headingFallback,
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            formatPrice(product.price),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 20),
          //sizes
          Text(
            l10n.sizeLabel,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final size in Product.sizes)
                ChoiceChip(
                  label: Text(size),
                  selected: _size == size,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _size = size),
                ),
            ],
          ),
          const SizedBox(height: 20),
          //quantity and add
          Row(
            children: [
              QuantityStepper(
                value: _quantity,
                onChanged: (value) => setState(() => _quantity = value),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _addToCart,
                  icon: const Icon(Icons.add_shopping_cart),
                  label: Text(l10n.addToCart),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text(
            l10n.productDetails,
            style: const TextStyle(
              fontFamily: AppFonts.heading,
              fontFamilyFallback: AppFonts.headingFallback,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            product.descriptionIn(arabic),
            style: const TextStyle(height: 1.5, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
