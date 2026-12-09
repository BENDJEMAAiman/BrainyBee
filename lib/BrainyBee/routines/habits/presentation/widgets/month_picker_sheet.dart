import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

/// Opens a small sheet to jump to any month of any year in the allowed range.
///
/// All three months are given as the FIRST day of the month. Returns the month
/// the user picked, or null if the sheet was closed.
Future<DateTime?> showMonthPickerSheet(
  BuildContext context, {
  required DateTime selectedMonth,
  required DateTime earliestMonth,
  required DateTime latestMonth,
}) {
  return showModalBottomSheet<DateTime>(
    context: context,
    backgroundColor: AppColors.buttonPrimary,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (_) => _MonthPickerSheet(
      selectedMonth: selectedMonth,
      earliestMonth: earliestMonth,
      latestMonth: latestMonth,
    ),
  );
}

class _MonthPickerSheet extends StatefulWidget {
  const _MonthPickerSheet({
    required this.selectedMonth,
    required this.earliestMonth,
    required this.latestMonth,
  });

  final DateTime selectedMonth;
  final DateTime earliestMonth;
  final DateTime latestMonth;

  @override
  State<_MonthPickerSheet> createState() => _MonthPickerSheetState();
}

class _MonthPickerSheetState extends State<_MonthPickerSheet> {
  late int _year;

  bool get _canGoBack => _year > widget.earliestMonth.year;
  bool get _canGoForward => _year < widget.latestMonth.year;

  @override
  void initState() {
    super.initState();
    _year = widget.selectedMonth.year;
  }

  bool _isAllowed(int month) {
    final candidate = DateTime(_year, month);

    return !candidate.isBefore(widget.earliestMonth) &&
        !candidate.isAfter(widget.latestMonth);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeName = Localizations.localeOf(context).toString();
    final isRtl = Bidi.isRtlLanguage(localeName);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textFieldBorder,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 22),

            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.textFieldBackground,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.calendar_month_rounded,
                    color: AppColors.headingLarge,
                    size: 23,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.habitsChooseMonth,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: AppColors.headingLarge,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.habitsJumpToMonth,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textFieldLabel,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: AppColors.textFieldBackground,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    tooltip: l10n.habitsPreviousYear,
                    onPressed: _canGoBack ? () => setState(() => _year--) : null,
                    // The arrow points the other way in right-to-left.
                    icon: Icon(
                      isRtl
                          ? Icons.chevron_right_rounded
                          : Icons.chevron_left_rounded,
                    ),
                    color: AppColors.headingLarge,
                    disabledColor: AppColors.textFieldLabel,
                  ),
                  Text(
                    '$_year',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.headingLarge,
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.habitsNextYear,
                    onPressed:
                        _canGoForward ? () => setState(() => _year++) : null,
                    icon: Icon(
                      isRtl
                          ? Icons.chevron_left_rounded
                          : Icons.chevron_right_rounded,
                    ),
                    color: AppColors.headingLarge,
                    disabledColor: AppColors.textFieldLabel,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.65,
              children: [
                for (var month = 1; month <= 12; month++)
                  _MonthChip(
                    label: DateFormat.MMM(localeName).format(DateTime(2000, month)),
                    enabled: _isAllowed(month),
                    selected: _year == widget.selectedMonth.year &&
                        month == widget.selectedMonth.month,
                    onTap: () =>
                        Navigator.of(context).pop(DateTime(_year, month)),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthChip extends StatelessWidget {
  const _MonthChip({
    required this.label,
    required this.enabled,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool enabled;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: enabled,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? AppColors.primaryButtonBackground
                : AppColors.textFieldBackground,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: selected
                  ? AppColors.primaryButtonBackground
                  : AppColors.textFieldBorder,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w700,
              color: enabled
                  ? (selected
                      ? AppColors.primaryButtonText
                      : AppColors.headingLarge)
                  : AppColors.textFieldLabel,
            ),
          ),
        ),
      ),
    );
  }
}