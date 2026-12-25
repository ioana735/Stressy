import '../l10n/l10n.dart';

/// Stilul de invatare ales de user — influenteaza cum se distribuie planul.
enum StudyStyle {
  /// Distribuit uniform pe zile (invatare constanta, repetitie distribuita).
  spaced,

  /// Intensiv spre final — mai putin la inceput, tot mai mult aproape de examen.
  cramming,
}

extension StudyStyleX on StudyStyle {
  String label(AppLocalizations l10n) => switch (this) {
        StudyStyle.spaced => l10n.styleSpaced,
        StudyStyle.cramming => l10n.styleCramming,
      };

  String description(AppLocalizations l10n) => switch (this) {
        StudyStyle.spaced => l10n.styleSpacedDesc,
        StudyStyle.cramming => l10n.styleCrammingDesc,
      };

  String get emoji => switch (this) {
        StudyStyle.spaced => '🧩',
        StudyStyle.cramming => '🔥',
      };

  /// Greutatea zilei [i] din [n] zile (mai mare = mai multe minute).
  double weight(int i, int n) => switch (this) {
        StudyStyle.spaced => 1.0,
        StudyStyle.cramming => (i + 1).toDouble(), // ramp liniar crescator
      };
}
