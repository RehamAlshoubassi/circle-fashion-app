import 'package:flutter/material.dart';

import '../core/l10n/l10n_extension.dart';
import '../core/theme/app_colors.dart';
import '../state/app_scope.dart';

//heart button
class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.productId,
    this.small = false,
  });

  final String productId;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final favorites = AppScope.of(context).favorites;
    return ListenableBuilder(
      listenable: favorites,
      builder: (context, _) {
        final saved = favorites.contains(productId);
        return IconButton(
          tooltip: saved
              ? context.l10n.removeFavorite
              : context.l10n.addFavorite,
          onPressed: () => favorites.toggle(productId),
          style: small
              ? IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  minimumSize: const Size(36, 36),
                  padding: EdgeInsets.zero,
                )
              : null,
          iconSize: small ? 20 : 24,
          icon: Icon(
            saved ? Icons.favorite : Icons.favorite_border,
            color: saved ? AppColors.danger : AppColors.textSecondary,
          ),
        );
      },
    );
  }
}
