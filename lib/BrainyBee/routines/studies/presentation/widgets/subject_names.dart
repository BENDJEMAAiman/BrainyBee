/// The school subjects the app knows, with their English and Arabic names.
///
/// A subject is saved as plain text (whatever the user typed or tapped), so the
/// same subject can be stored as "Mathematics", "الرياضيات" or "maths". This
/// class recognises all of these, so the app can:
///   - show the subject in the CURRENT language ([display]),
///   - treat "Mathematics" and "الرياضيات" as the same subject ([same]),
///   - give both the same colour ([key]).
///
/// To add a subject, add one line to [_subjects]: English name, Arabic name,
/// and any other spellings people might type.
class SubjectNames {
  SubjectNames._();

  static const List<_Subject> _subjects = [
    _Subject('Arabic', 'اللغة العربية', [
      'arabic language', 'arabe', 'عربية', 'العربية',
    ]),
    _Subject('Arabic Literature', 'الأدب العربي', [
      'arabic lit', 'literature', 'litterature arabe', 'littérature arabe',
      'أدب عربي', 'الادب العربي', 'الأدب',
    ]),
    _Subject('Biology', 'علوم الطبيعة والحياة', [
      'svt', 'natural sciences', 'natural science', 'الأحياء', 'علوم طبيعية',
    ]),
    _Subject('Physics & Chemistry', 'العلوم الفيزيائية', [
      'physics and chemistry', 'physics', 'chemistry', 'physique',
      'physique chimie', 'الفيزياء', 'الفيزياء والكيمياء', 'فيزياء',
    ]),
    _Subject('English', 'اللغة الإنجليزية', [
      'anglais', 'الإنجليزية', 'الانجليزية', 'اللغة الانجليزية',
    ]),
    _Subject('History', 'التاريخ', ['histoire']),
    _Subject('Mathematics', 'الرياضيات', [
      'math', 'maths', 'mathematiques', 'mathématiques', 'رياضيات',
    ]),
    _Subject('French', 'اللغة الفرنسية', [
      'francais', 'français', 'الفرنسية',
    ]),
    _Subject('Geography', 'الجغرافيا', ['geo', 'géographie', 'جغرافيا']),
    _Subject('Islamic Education', 'التربية الإسلامية', [
      'islamic', 'islamic studies', 'التربية الاسلامية',
    ]),
    _Subject('Civics', 'التربية المدنية', [
      'civil', 'civic', 'civic education', 'education civique',
      'مدنية', 'التربية المدنيّة',
    ]),
    _Subject('Sport', 'التربية البدنية', [
      'pe', 'physical education', 'eps', 'sports', 'رياضة',
      'التربية البدنية والرياضية',
    ]),
    _Subject('Music', 'التربية الموسيقية', [
      'musique', 'موسيقى', 'الموسيقى',
    ]),
    _Subject('Informatics', 'الإعلام الآلي', [
      'informatique', 'computer science', 'computing', 'it', 'cs',
      'الاعلام الالي', 'المعلوماتية',
    ]),
  ];

  static String _clean(String text) => text.trim().toLowerCase();

  static _Subject? _find(String text) {
    final name = _clean(text);
    if (name.isEmpty) return null;

    for (final subject in _subjects) {
      if (subject.matches(name)) return subject;
    }
    return null;
  }

  /// The subject written for the given language ('ar' or anything else for
  /// English). A subject the app does not know is returned as typed.
  static String display(String stored, String languageCode) {
    final subject = _find(stored);
    if (subject == null) return stored;
    return languageCode == 'ar' ? subject.ar : subject.en;
  }

  /// The built-in subjects, written for the given language.
  static List<String> defaults(String languageCode) {
    return [
      for (final subject in _subjects)
        languageCode == 'ar' ? subject.ar : subject.en,
    ];
  }

  /// True when both texts are the same subject (in any language or spelling).
  static bool same(String a, String b) => key(a) == key(b);

  /// A language-independent identifier, used to compare subjects and to pick
  /// a colour.
  static String key(String subject) {
    final known = _find(subject);
    return known == null ? _clean(subject) : known.en.toLowerCase();
  }
}

class _Subject {
  const _Subject(this.en, this.ar, this.aliases);

  final String en;
  final String ar;
  final List<String> aliases;

  bool matches(String cleanName) {
    return cleanName == en.toLowerCase() ||
        cleanName == ar ||
        aliases.contains(cleanName);
  }
}