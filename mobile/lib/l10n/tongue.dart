import 'package:flutter/widgets.dart';

import 'package:fixy/data/models.dart';
import 'package:fixy/l10n/app_localizations.dart';
import 'package:fixy/services/provider_service.dart';

extension Tongue on BuildContext {
  AppLocalizations get t => AppLocalizations.of(this)!;
}

extension Wording on AppLocalizations {
  String trade(Category craft) => switch (craft) {
        Category.plombier => tradePlombier,
        Category.electricien => tradeElectricien,
        Category.macon => tradeMacon,
        Category.peintre => tradePeintre,
        Category.nettoyeur => tradeNettoyeur,
        Category.menuisier => tradeMenuisier,
        Category.climatisation => tradeClimatisation,
        Category.serrurier => tradeSerrurier,
      };

  String stage(RequestStatus step) => switch (step) {
        RequestStatus.enAttente => statusPending,
        RequestStatus.acceptee => statusAccepted,
        RequestStatus.terminee => statusDone,
        RequestStatus.annulee => statusCancelled,
      };

  String order(SortBy rule) => switch (rule) {
        SortBy.recommended => sortRecommended,
        SortBy.rating => sortRating,
        SortBy.priceAsc => sortPriceAsc,
        SortBy.priceDesc => sortPriceDesc,
        SortBy.experience => sortExperience,
      };
}
