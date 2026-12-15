import 'package:flutter/material.dart';

import '../core/l10n/l10n_extension.dart';
import '../core/l10n/labels.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_fonts.dart';
import '../core/utils/price_format.dart';
import '../models/donation.dart';
import '../models/order.dart';
import '../state/app_scope.dart';
import '../widgets/empty_state.dart';

//orders and donations history
class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final activity = AppScope.of(context).activity;
    final l10n = context.l10n;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.activityTitle),
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.ordersTab),
              Tab(text: l10n.donationsTab),
            ],
          ),
        ),
        body: ListenableBuilder(
          listenable: activity,
          builder: (context, _) => Column(
            children: [
              //impact
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: _ImpactCard(savedKg: activity.savedKg),
              ),
              //totals
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        value: '${activity.orders.length}',
                        label: l10n.ordersPlaced,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        value: '${activity.donatedPieces}',
                        label: l10n.piecesDonated,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    activity.orders.isEmpty
                        ? EmptyState(
                            icon: Icons.receipt_long_outlined,
                            title: l10n.noOrdersTitle,
                            message: l10n.noOrdersMessage,
                          )
                        : ListView(
                            padding: const EdgeInsets.all(20),
                            children: [
                              for (final order in activity.orders)
                                _OrderTile(order: order),
                            ],
                          ),
                    activity.donations.isEmpty
                        ? EmptyState(
                            icon: Icons.volunteer_activism_outlined,
                            title: l10n.noDonationsTitle,
                            message: l10n.noDonationsMessage,
                          )
                        : ListView(
                            padding: const EdgeInsets.all(20),
                            children: [
                              for (final donation in activity.donations)
                                _DonationTile(donation: donation),
                            ],
                          ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _date(DateTime date) => '${date.day}/${date.month}/${date.year}';

//textile waste saved by donating
class _ImpactCard extends StatelessWidget {
  const _ImpactCard({required this.savedKg});

  final double savedKg;

  @override
  Widget build(BuildContext context) {
    final hasImpact = savedKg > 0;
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.eco, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hasImpact
                      ? l10n.impactKg(savedKg.toStringAsFixed(1))
                      : l10n.impactTitle,
                  style: TextStyle(
                    fontFamily: context.isArabic
                        ? AppFonts.headingArabic
                        : AppFonts.heading,
                    fontFamilyFallback: AppFonts.headingFallback,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  hasImpact ? l10n.impactMessage : l10n.impactEmpty,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontFamily: context.isArabic
                  ? AppFonts.headingArabic
                  : AppFonts.heading,
              fontFamilyFallback: AppFonts.headingFallback,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderTile extends StatelessWidget {
  const _OrderTile({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.surface,
      child: ListTile(
        leading: const Icon(Icons.receipt_long, color: AppColors.primary),
        title: Text(
          context.l10n.orderNumber(order.id.substring(order.id.length - 5)),
        ),
        subtitle: Text(
          '${context.l10n.itemsCount(order.itemCount)}  •  ${_date(order.createdAt)}',
        ),
        trailing: Text(
          formatPrice(order.total),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}

class _DonationTile extends StatelessWidget {
  const _DonationTile({required this.donation});

  final Donation donation;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: AppColors.surface,
      child: ListTile(
        leading: const Icon(Icons.volunteer_activism, color: AppColors.primary),
        title: Text(
          '${donation.quantity} × ${donation.type.label(context.l10n)}',
        ),
        subtitle: Text(
          '${donation.condition.label(context.l10n)}  •  ${_date(donation.createdAt)}',
        ),
        trailing: Text(
          context.l10n.pendingPickup,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ),
    );
  }
}
