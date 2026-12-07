import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/core/locatization/locale_cubit.dart';

import 'package:mobile_app_project/l10n/app_localizations.dart';

/// Two buttons: English / Arabic. Put it anywhere (for example on the profile
/// screen). The whole app changes language immediately.
///
/// Built from plain boxes (no chips, no ink effects) so it does not need a
/// Material widget above it.
class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final current = context.watch<LocaleCubit>().state.languageCode;

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      runSpacing: 6,
      children: [
        Text(
          l10n.language,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        ),
        _LanguageOption(
          label: l10n.english,
          selected: current == 'en',
          onTap: () => context.read<LocaleCubit>().setLanguage('en'),
        ),
        _LanguageOption(
          label: l10n.arabic,
          selected: current == 'ar',
          onTap: () => context.read<LocaleCubit>().setLanguage('ar'),
        ),
      ],
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFFD84D) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE3E3E3)),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}