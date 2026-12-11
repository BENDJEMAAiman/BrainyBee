import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/subject_names.dart';

void main() {
  group('SubjectNames', () {
    test('shows a known subject in the current language', () {
      expect(SubjectNames.display('Mathematics', 'ar'), 'الرياضيات');
      expect(SubjectNames.display('الرياضيات', 'en'), 'Mathematics');
    });

    test('recognises other spellings', () {
      expect(SubjectNames.display('maths', 'ar'), 'الرياضيات');
      expect(SubjectNames.display('Informatique', 'en'), 'Informatics');
      expect(SubjectNames.display('civil', 'ar'), 'التربية المدنية');
    });

    test('keeps a subject it does not know as typed', () {
      expect(SubjectNames.display('Robotics', 'ar'), 'Robotics');
    });

    test('the same subject in two languages is equal and has one key', () {
      expect(SubjectNames.same('Physics & Chemistry', 'العلوم الفيزيائية'), isTrue);
      expect(SubjectNames.same('Music', 'Sport'), isFalse);
      expect(SubjectNames.key('Mathematics'), SubjectNames.key('الرياضيات'));
    });

    test('has the built-in subjects in both languages', () {
      expect(SubjectNames.defaults('en'), contains('Music'));
      expect(SubjectNames.defaults('ar'), contains('التربية الموسيقية'));
      expect(
        SubjectNames.defaults('en').length,
        SubjectNames.defaults('ar').length,
      );
    });
  });
}