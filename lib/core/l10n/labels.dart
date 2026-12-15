import '../../models/donation.dart';
import '../../models/product.dart';
import 'app_localizations.dart';

//names of the enums in the app language
extension ProductCategoryText on ProductCategory {
  String label(AppLocalizations l10n) => switch (this) {
    ProductCategory.coats => l10n.categoryCoats,
    ProductCategory.dresses => l10n.categoryDresses,
    ProductCategory.tops => l10n.categoryTops,
    ProductCategory.bottoms => l10n.categoryBottoms,
    ProductCategory.suits => l10n.categorySuits,
  };
}

extension ClothingTypeText on ClothingType {
  String label(AppLocalizations l10n) => switch (this) {
    ClothingType.shirts => l10n.typeShirts,
    ClothingType.pants => l10n.typePants,
    ClothingType.jackets => l10n.typeJackets,
    ClothingType.dresses => l10n.typeDresses,
    ClothingType.coats => l10n.typeCoats,
    ClothingType.blazers => l10n.typeBlazers,
    ClothingType.skirts => l10n.typeSkirts,
    ClothingType.jumpsuits => l10n.typeJumpsuits,
  };
}

extension ClothingConditionText on ClothingCondition {
  String label(AppLocalizations l10n) => switch (this) {
    ClothingCondition.asNew => l10n.conditionNew,
    ClothingCondition.gentlyUsed => l10n.conditionGentlyUsed,
    ClothingCondition.used => l10n.conditionUsed,
  };
}
