import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/subject_color.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/subject_names.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

Future<String?> showTimetableCellSheet(
  BuildContext context, {
  required String title,
  required String initial,
  required List<String> suggestions,
}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.buttonPrimary,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(24),
      ),
    ),
    builder: (_) => _TimetableCellSheet(
      title: title,
      initial: initial,
      suggestions: suggestions,
    ),
  );
}

class _TimetableCellSheet extends StatefulWidget {
  const _TimetableCellSheet({
    required this.title,
    required this.initial,
    required this.suggestions,
  });

  final String title;
  final String initial;
  final List<String> suggestions;

  @override
  State<_TimetableCellSheet> createState() => _TimetableCellSheetState();
}

class _TimetableCellSheetState extends State<_TimetableCellSheet> {
  late final TextEditingController _controller;

  bool get _hasInitial => widget.initial.trim().isNotEmpty;
  bool get _canSave => _controller.text.trim().isNotEmpty;

  /// The built-in subjects, then the ones already in the timetable. All are
  /// shown in the app's language, and each subject appears only once.
  List<String> _allSuggestions(String languageCode) {
    final result = <String>[];

    final all = [
      ...SubjectNames.defaults(languageCode),
      for (final subject in widget.suggestions)
        if (subject.trim().isNotEmpty)
          SubjectNames.display(subject, languageCode),
    ];

    for (final subject in all) {
      if (!result.any((existing) => SubjectNames.same(existing, subject))) {
        result.add(subject);
      }
    }

    return result;
  }

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initial);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _pickSuggestion(String subject) {
    setState(() {
      _controller.text = subject;
      _controller.selection = TextSelection.collapsed(
        offset: subject.length,
      );
    });
  }

  void _save() {
    if (!_canSave) return;
    Navigator.of(context).pop(_controller.text.trim());
  }

  void _clear() => Navigator.of(context).pop('');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textFieldBorder,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.headingLarge,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _controller,
                autofocus: true,
                maxLength: 24,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.done,
                cursorColor: AppColors.primaryButtonBackground,
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) => _save(),
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.headingLarge,
                ),
                decoration: InputDecoration(
                  hintText: l10n.studiesSubjectHint,
                  hintStyle: const TextStyle(
                    color: AppColors.textFieldLabel,
                  ),
                  counterText: '',
                  filled: true,
                  fillColor: AppColors.textFieldBackground,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppColors.primaryButtonBackground,
                      width: 2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.studiesYourSubjects,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textFieldLabel,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final subject in _allSuggestions(
                      Localizations.localeOf(context).languageCode,
                    ))
                    _SubjectChip(
                      subject: subject,
                      onTap: () => _pickSuggestion(subject),
                    ),
                ],
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  if (_hasInitial) ...[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _clear,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.headingLarge,
                          side: const BorderSide(
                            color: AppColors.textFieldBorder,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          l10n.studiesClear,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _canSave ? _save : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryButtonBackground,
                        foregroundColor: AppColors.primaryButtonText,
                        disabledBackgroundColor: AppColors.textFieldBorder,
                        disabledForegroundColor: AppColors.textFieldLabel,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        l10n.studiesSave,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SubjectChip extends StatelessWidget {
  const _SubjectChip({
    required this.subject,
    required this.onTap,
  });

  final String subject;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Semantics(
      button: true,
      label: l10n.studiesUseSubject(subject),
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: SubjectColors.of(subject),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            subject,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.headingLarge,
            ),
          ),
        ),
      ),
    );
  }
}