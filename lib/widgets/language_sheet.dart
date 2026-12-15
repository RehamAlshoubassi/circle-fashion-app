import 'package:flutter/material.dart';

import '../core/l10n/l10n_extension.dart';
import '../core/theme/app_colors.dart';
import '../state/app_scope.dart';

//choose the app language
Future<void> showLanguageSheet(BuildContext context) {
  final language = AppScope.of(context).language;
  final options = <(String?, String)>[
    (null, context.l10n.languageSystem),
    ('ar', 'العربية'),
    ('en', 'English'),
  ];
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.l10n.languageTitle,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          for (final (code, label) in options)
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 2,
              ),
              title: Text(
                label,
                style: TextStyle(
                  fontSize: code == 'ar' && !context.isArabic ? 17 : null,
                  height: 1.4,
                ),
              ),
              trailing: language.code == code
                  ? const Icon(Icons.check_circle, color: AppColors.primary)
                  : null,
              onTap: () {
                language.choose(code);
                Navigator.pop(sheetContext);
              },
            ),
          const SizedBox(height: 24),
        ],
      ),
    ),
  );
}
