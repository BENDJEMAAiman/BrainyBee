import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Gives the Material widgets (text fields, bottom sheets, date pickers...)
/// their built-in texts for ANY app language.
///
/// The default delegate only supports English, so with the app in Arabic the
/// Material widgets fail with "No MaterialLocalizations found". This delegate
/// answers for every language by using the English texts. Our own screens are
/// still translated through AppLocalizations.
class MaterialFallbackLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const MaterialFallbackLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) {
    return SynchronousFuture<MaterialLocalizations>(
      const DefaultMaterialLocalizations(),
    );
  }

  @override
  bool shouldReload(MaterialFallbackLocalizationsDelegate old) => false;
}