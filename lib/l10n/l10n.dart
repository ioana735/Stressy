import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../models/tracker_settings.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Textele pentru locurile fara BuildContext (notificari). Aceeasi alegere ca
/// in MaterialApp: limba din Setari sau, pe "system", limba telefonului.
AppLocalizations l10nFor(TrackerSettings s) => lookupAppLocalizations(
    s.language == 'system'
        ? basicLocaleListResolution(
            WidgetsBinding.instance.platformDispatcher.locales,
            AppLocalizations.supportedLocales)
        : Locale(s.language));

/// "6.1.2027" in romana, "6 Jan 2027" in engleza (fara confuzie zi/luna).
String formatDate(AppLocalizations l10n, DateTime d) => l10n.localeName == 'ro'
    ? '${d.day}.${d.month}.${d.year}'
    : DateFormat('d MMM y', l10n.localeName).format(d);

const _monthsRo = [
  'ian', 'feb', 'mar', 'apr', 'mai', 'iun', //
  'iul', 'aug', 'sep', 'oct', 'noi', 'dec',
];
const _weekdaysRo = ['Lun', 'Mar', 'Mie', 'Joi', 'Vin', 'Sâm', 'Dum'];

/// "Mar 28 aug" in romana, "Tue 28 Aug" in engleza.
String formatWeekday(AppLocalizations l10n, DateTime d) =>
    l10n.localeName == 'ro'
        ? '${_weekdaysRo[d.weekday - 1]} ${d.day} ${_monthsRo[d.month - 1]}'
        : DateFormat('E d MMM', l10n.localeName).format(d);
