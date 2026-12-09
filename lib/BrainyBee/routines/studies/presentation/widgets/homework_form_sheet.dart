import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/homework_date_text.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/subject_color.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/subject_names.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

/// What the user typed and picked in the homework form.
class HomeworkFormData {
  const HomeworkFormData({
    required this.title,
    required this.subject,
    required this.dueDate,
  });

  final String title;
  final String subject;
  final DateTime dueDate;
}

/// What the form returns: either the data to save, or "delete this homework".
class HomeworkFormResult {
  const HomeworkFormResult.save(this.data) : isDelete = false;

  const HomeworkFormResult.delete()
      : data = null,
        isDelete = true;

  final HomeworkFormData? data;
  final bool isDelete;
}

Future<HomeworkFormResult?> showHomeworkFormSheet(
  BuildContext context, {
  required DateTime today,
  required List<String> subjects,
  HomeworkFormData? initial,
}) {
  return showModalBottomSheet<HomeworkFormResult>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.buttonPrimary,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(24),
      ),
    ),
    builder: (_) => _HomeworkFormSheet(
      today: today,
      subjects: subjects,
      initial: initial,
    ),
  );
}

class _HomeworkFormSheet extends StatefulWidget {
  const _HomeworkFormSheet({
    required this.today,
    required this.subjects,
    required this.initial,
  });

  final DateTime today;
  final List<String> subjects;
  final HomeworkFormData? initial;

  @override
  State<_HomeworkFormSheet> createState() => _HomeworkFormSheetState();
}

class _HomeworkFormSheetState extends State<_HomeworkFormSheet> {
  late final TextEditingController _titleController;
  late final DateTime _today;
  late String _subject;
  late DateTime _dueDate;

  bool get _isEditing => widget.initial != null;

  bool get _canSave => _titleController.text.trim().isNotEmpty;

  DateTime get _tomorrow =>
      DateTime(_today.year, _today.month, _today.day + 1);

  @override
  void initState() {
    super.initState();

    _today = Homework.dateOnly(widget.today);

    final initial = widget.initial;

    _titleController = TextEditingController(
      text: initial?.title ?? '',
    );

    _subject = initial?.subject ?? '';

    _dueDate = initial == null
        ? _tomorrow
        : Homework.dateOnly(initial.dueDate);
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  /// The subjects to pick from: the ones in the timetable (each subject only
  /// once, even if it was typed in two languages), plus the current one.
  List<String> get _subjectChoices {
    final choices = <String>[];

    for (final subject in widget.subjects) {
      if (!choices.any((existing) => SubjectNames.same(existing, subject))) {
        choices.add(subject);
      }
    }

    if (_subject.isNotEmpty &&
        !choices.any((existing) => SubjectNames.same(existing, _subject))) {
      choices.add(_subject);
    }

    return choices;
  }

  Future<void> _pickDate() async {
    final firstDate = _dueDate.isBefore(_today) ? _dueDate : _today;

    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: firstDate,
      lastDate: DateTime(
        _today.year + 1,
        _today.month,
        _today.day,
      ),
      builder: (context, child) {
        final theme = Theme.of(context);

        return Theme(
          data: theme.copyWith(
            colorScheme: theme.colorScheme.copyWith(
              primary: AppColors.primaryButtonBackground,
              onPrimary: AppColors.primaryButtonText,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked == null || !mounted) return;

    setState(() {
      _dueDate = Homework.dateOnly(picked);
    });
  }

  void _save() {
    if (!_canSave) return;

    Navigator.of(context).pop(
      HomeworkFormResult.save(
        HomeworkFormData(
          title: _titleController.text.trim(),
          subject: _subject,
          dueDate: _dueDate,
        ),
      ),
    );
  }

  Future<void> _confirmDelete() async {
    final l10n = AppLocalizations.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.buttonPrimary,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          l10n.studiesDeleteTitle,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.headingLarge,
          ),
        ),
        content: Text(
          l10n.studiesDeleteMessage,
          style: const TextStyle(
            color: AppColors.textFieldLabel,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.textFieldLabel,
            ),
            child: Text(l10n.studiesCancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryButtonBackground,
              foregroundColor: AppColors.primaryButtonText,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              l10n.studiesDelete,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      Navigator.of(context).pop(
        const HomeworkFormResult.delete(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeName = Localizations.localeOf(context).toString();
    final languageCode = Localizations.localeOf(context).languageCode;
    final choices = _subjectChoices;

    final isCustomDate = _dueDate != _today && _dueDate != _tomorrow;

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
                _isEditing ? l10n.studiesEditHomework : l10n.studiesNewHomework,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.headingLarge,
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _titleController,
                autofocus: !_isEditing,
                maxLength: 60,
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
                  hintText: l10n.studiesHomeworkHint,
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

              const SizedBox(height: 18),

              _Label(l10n.studiesSubject),

              const SizedBox(height: 8),

              if (choices.isEmpty)
                Text(
                  l10n.studiesFillTimetableFirst,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textFieldLabel,
                  ),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final subject in choices)
                      _ChoiceChip(
                        label: SubjectNames.display(subject, languageCode),
                        color: SubjectColors.of(subject),
                        selected:
                            SubjectNames.same(subject, _subject),
                        onTap: () {
                          final isSelected =
                              SubjectNames.same(subject, _subject);

                          setState(() {
                            _subject = isSelected ? '' : subject;
                          });
                        },
                      ),
                  ],
                ),

              const SizedBox(height: 18),

              _Label(l10n.studiesDue),

              const SizedBox(height: 8),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _ChoiceChip(
                    label: l10n.studiesToday,
                    color: AppColors.textFieldBackground,
                    selected: _dueDate == _today,
                    onTap: () {
                      setState(() {
                        _dueDate = _today;
                      });
                    },
                  ),
                  _ChoiceChip(
                    label: l10n.studiesTomorrow,
                    color: AppColors.textFieldBackground,
                    selected: _dueDate == _tomorrow,
                    onTap: () {
                      setState(() {
                        _dueDate = _tomorrow;
                      });
                    },
                  ),
                  _ChoiceChip(
                    label: isCustomDate
                        ? HomeworkDateText.short(_dueDate, localeName)
                        : l10n.studiesPickDate,
                    icon: Icons.calendar_today_outlined,
                    color: AppColors.textFieldBackground,
                    selected: isCustomDate,
                    onTap: _pickDate,
                  ),
                ],
              ),

              const SizedBox(height: 22),

              ElevatedButton(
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
                  _isEditing ? l10n.studiesSaveChanges : l10n.studiesAddHomework,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              if (_isEditing) ...[
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: _confirmDelete,
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    size: 20,
                  ),
                  label: Text(
                    l10n.studiesDeleteHomework,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.brainyRed,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.textFieldLabel,
      ),
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  const _ChoiceChip({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 9,
          ),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected
                  ? AppColors.primaryButtonBackground
                  : Colors.transparent,
              width: 2,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 16,
                  color: AppColors.headingLarge,
                ),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight:
                      selected ? FontWeight.w800 : FontWeight.w600,
                  color: AppColors.headingLarge,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}