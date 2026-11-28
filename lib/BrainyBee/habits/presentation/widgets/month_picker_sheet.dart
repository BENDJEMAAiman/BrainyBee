import 'package:flutter/material.dart';

import 'package:mobile_app_project/core/theme/bee_colors.dart';

const List<String> _monthShortNames = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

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
    backgroundColor: BeeColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Small grab handle at the top of the sheet.
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: BeeColors.fieldBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ---- Year with arrows ----
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  tooltip: 'Previous year',
                  onPressed: _canGoBack ? () => setState(() => _year--) : null,
                  icon: const Icon(Icons.chevron_left_rounded),
                  color: BeeColors.ink,
                  disabledColor: BeeColors.hint,
                ),
                SizedBox(
                  width: 100,
                  child: Text(
                    '$_year',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: BeeColors.ink,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Next year',
                  onPressed:
                      _canGoForward ? () => setState(() => _year++) : null,
                  icon: const Icon(Icons.chevron_right_rounded),
                  color: BeeColors.ink,
                  disabledColor: BeeColors.hint,
                ),
              ],
            ),
            const SizedBox(height: 12),

            // ---- The twelve months ----
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.9,
              children: [
                for (var month = 1; month <= 12; month++)
                  _MonthChip(
                    label: _monthShortNames[month - 1],
                    enabled: _isAllowed(month),
                    selected:
                        _year == widget.selectedMonth.year &&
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
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? BeeColors.amber : BeeColors.fieldBackground,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
              color: enabled ? BeeColors.ink : BeeColors.hint,
            ),
          ),
        ),
      ),
    );
  }
}