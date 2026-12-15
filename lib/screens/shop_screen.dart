import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_fonts.dart';
import '../core/l10n/l10n_extension.dart';
import '../core/l10n/labels.dart';
import '../data/product_catalog.dart';
import '../models/product.dart';
import '../state/app_scope.dart';
import '../widgets/empty_state.dart';
import '../widgets/product_card.dart';
import '../widgets/language_sheet.dart';
import 'product_screen.dart';

//shop
class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key, required this.onDonate});

  final VoidCallback onDonate;

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  ProductCategory? _category;
  bool _favoritesOnly = false;

  List<Product> _products(BuildContext context) {
    if (_favoritesOnly) {
      final favorites = AppScope.of(context).favorites;
      return productCatalog
          .where((product) => favorites.contains(product.id))
          .toList();
    }
    return _category == null
        ? productCatalog
        : productCatalog
              .where((product) => product.category == _category)
              .toList();
  }

  void _select(ProductCategory? category, {bool favorites = false}) =>
      setState(() {
        _category = category;
        _favoritesOnly = favorites;
      });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppScope.of(context).favorites,
      builder: (context, _) => _build(context),
    );
  }

  Widget _build(BuildContext context) {
    final products = _products(context);
    final l10n = context.l10n;
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: _ShopHeader()),
          SliverToBoxAdapter(child: _DonateBanner(onTap: widget.onDonate)),
          //category filter
          SliverToBoxAdapter(
            child: SizedBox(
              height: 56,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                children: [
                  _CategoryChip(
                    label: l10n.categoryAll,
                    selected: _category == null && !_favoritesOnly,
                    onTap: () => _select(null),
                  ),
                  _CategoryChip(
                    label: l10n.categoryFavorites,
                    icon: Icons.favorite,
                    selected: _favoritesOnly,
                    onTap: () => _select(null, favorites: true),
                  ),
                  for (final category in ProductCategory.values)
                    _CategoryChip(
                      label: category.label(l10n),
                      selected: _category == category,
                      onTap: () => _select(category),
                    ),
                ],
              ),
            ),
          ),
          //no favorites yet
          if (products.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                icon: Icons.favorite_border,
                title: l10n.noFavoritesTitle,
                message: l10n.noFavoritesBody,
              ),
            ),
          //product grid
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            sliver: SliverGrid.builder(
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 16,
                childAspectRatio: 0.62,
              ),
              itemBuilder: (context, index) => ProductCard(
                product: products[index],
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProductScreen(product: products[index]),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//logo and welcome text
class _ShopHeader extends StatelessWidget {
  const _ShopHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Image.asset('assets/images/logo.png', width: 52, height: 52),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.appTitle,
                  style: const TextStyle(
                    fontFamily: AppFonts.heading,
                    fontFamilyFallback: AppFonts.headingFallback,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  context.l10n.shopTagline,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: context.l10n.languageTitle,
            icon: const Icon(Icons.translate, color: AppColors.primary),
            onPressed: () => showLanguageSheet(context),
          ),
        ],
      ),
    );
  }
}

//donate banner
class _DonateBanner extends StatelessWidget {
  const _DonateBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 8, 20, 4),
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.donateBannerTitle,
                  style: TextStyle(
                    fontFamily: context.isArabic
                        ? AppFonts.headingArabic
                        : AppFonts.heading,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.donateBannerBody,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: onTap,
                  icon: const Icon(Icons.volunteer_activism, size: 18),
                  label: Text(l10n.donateBannerButton),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primaryDark,
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    textStyle: const TextStyle(
                      fontFamily: AppFonts.body,
                      fontFamilyFallback: AppFonts.bodyFallback,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.15),
            ),
            child: const Icon(Icons.recycling, color: Colors.white, size: 34),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: ChoiceChip(
        avatar: icon == null
            ? null
            : Icon(icon, size: 16, color: AppColors.danger),
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        showCheckmark: false,
      ),
    );
  }
}
