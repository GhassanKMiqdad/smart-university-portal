import 'package:flutter_test/flutter_test.dart';
import 'package:smart_university_portal/data/local_profile.dart';

void main() {
  test('creates contact links with the appropriate scheme', () {
    expect(
      emailLink(' student@example.org ').toString(),
      'mailto:student@example.org',
    );
    expect(phoneLink('+1 (202) 555-0123').toString(), 'tel:+12025550123');
    expect(
      cvLink(' https://example.org/student.pdf ').toString(),
      'https://example.org/student.pdf',
    );
  });

  test('rejects missing and invalid contact details', () {
    expect(emailLink(''), isNull);
    expect(emailLink('student@example.org?bcc=other@example.org'), isNull);
    expect(phoneLink(''), isNull);
    expect(phoneLink('+1-200,555'), isNull);
    expect(cvLink(''), isNull);
    expect(cvLink('http://example.org/student.pdf'), isNull);
    expect(cvLink('https://user@example.org/student.pdf'), isNull);
  });
}
