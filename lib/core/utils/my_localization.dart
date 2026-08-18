import 'package:flutter/material.dart';
import 'package:lingo_keep/l10n/app_localizations.dart';

extension MyLocalization on BuildContext {
  AppLocalizations get translate => AppLocalizations.of(this)!;
}
