import 'package:flutter/material.dart';

import '../core/l10n/l10n_extension.dart';
import '../state/app_scope.dart';
import 'activity_screen.dart';
import 'cart_screen.dart';
import 'donate_screen.dart';
import 'shop_screen.dart';

//bottom navigation
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _open(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final cart = AppScope.of(context).cart;
    final l10n = context.l10n;
    final screens = [
      ShopScreen(onDonate: () => _open(2)),
      CartScreen(onBrowse: () => _open(0)),
      DonateScreen(onDone: () => _open(3)),
      const ActivityScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: screens),
      bottomNavigationBar: ListenableBuilder(
        listenable: cart,
        builder: (context, _) => NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _open,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.storefront_outlined),
              selectedIcon: const Icon(Icons.storefront),
              label: l10n.navShop,
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: cart.count > 0,
                label: Text('${cart.count}'),
                child: const Icon(Icons.shopping_bag_outlined),
              ),
              selectedIcon: Badge(
                isLabelVisible: cart.count > 0,
                label: Text('${cart.count}'),
                child: const Icon(Icons.shopping_bag),
              ),
              label: l10n.navCart,
            ),
            NavigationDestination(
              icon: const Icon(Icons.volunteer_activism_outlined),
              selectedIcon: const Icon(Icons.volunteer_activism),
              label: l10n.navDonate,
            ),
            NavigationDestination(
              icon: const Icon(Icons.history_outlined),
              selectedIcon: const Icon(Icons.history),
              label: l10n.navActivity,
            ),
          ],
        ),
      ),
    );
  }
}
