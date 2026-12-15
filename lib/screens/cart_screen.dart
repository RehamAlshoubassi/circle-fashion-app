import 'package:flutter/material.dart';

import '../core/l10n/l10n_extension.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/price_format.dart';
import '../models/cart_item.dart';
import '../state/app_scope.dart';
import '../widgets/empty_state.dart';
import '../widgets/quantity_stepper.dart';
import '../widgets/summary_row.dart';

//cart
class CartScreen extends StatefulWidget {
  const CartScreen({super.key, required this.onBrowse});

  final VoidCallback onBrowse;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _couponController = TextEditingController();

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  void _applyCoupon() {
    final ok = AppScope.of(context).cart.applyCoupon(_couponController.text);
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok ? context.l10n.couponApplied : context.l10n.couponInvalid,
        ),
      ),
    );
  }

  Future<void> _placeOrder() async {
    final scope = AppScope.of(context);
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.placeOrderTitle),
        content: Text(l10n.placeOrderMessage(formatPrice(scope.cart.total))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await scope.activity.addOrder(scope.cart.checkout());
    _couponController.clear();
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.orderPlaced)));
  }

  @override
  Widget build(BuildContext context) {
    final cart = AppScope.of(context).cart;
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.cartTitle)),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, _) {
          if (cart.isEmpty) {
            return EmptyState(
              icon: Icons.shopping_bag_outlined,
              title: l10n.cartEmptyTitle,
              message: l10n.cartEmptyMessage,
              action: OutlinedButton(
                onPressed: widget.onBrowse,
                child: Text(l10n.startShopping),
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              for (final item in cart.items) _CartTile(item: item),
              const SizedBox(height: 12),
              //coupon
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _couponController,
                      textCapitalization: TextCapitalization.characters,
                      decoration: InputDecoration(hintText: l10n.couponHint),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    height: 52,
                    child: OutlinedButton(
                      onPressed: _applyCoupon,
                      child: Text(l10n.apply),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              //totals
              SummaryRow(
                label: l10n.subtotal,
                value: formatPrice(cart.subtotal),
              ),
              if (cart.coupon != null)
                SummaryRow(
                  label: l10n.discountWithCode(cart.coupon!),
                  value: '- ${formatPrice(cart.discount)}',
                ),
              SummaryRow(label: l10n.shipping, value: l10n.free),
              const Divider(height: 24),
              SummaryRow(
                label: l10n.total,
                value: formatPrice(cart.total),
                bold: true,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _placeOrder,
                child: Text(l10n.placeOrder),
              ),
            ],
          );
        },
      ),
    );
  }
}

//cart line
class _CartTile extends StatelessWidget {
  const _CartTile({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final cart = AppScope.of(context).cart;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            width: 76,
            height: 86,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Image.asset(item.product.cover, fit: BoxFit.contain),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.nameIn(context.isArabic),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  context.l10n.sizeAndPrice(
                    item.size,
                    formatPrice(item.product.price),
                  ),
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                QuantityStepper(
                  value: item.quantity,
                  min: 0,
                  onChanged: (value) => cart.setQuantity(item, value),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: context.l10n.remove,
            icon: const Icon(Icons.delete_outline),
            onPressed: () => cart.remove(item),
          ),
        ],
      ),
    );
  }
}
