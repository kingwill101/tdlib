import 'package:test/test.dart';

import '../tool/update_tdlib.dart';

void main() {
  const newCommit = 'b04fce43724cbbe58646f8a1966bb8fc9c3c2a6d';

  group('replaceTdlibCommit', () {
    test('replaces the pinned commit', () {
      const content = """
const kTDLibCommit = '022d60202e446ad1287b9fb68e687c8a0760788b';
const kTDLibRepo = 'https://github.com/tdlib/td.git';
""";
      expect(
        replaceTdlibCommit(content, newCommit),
        contains("const kTDLibCommit = '$newCommit';"),
      );
    });

    test('throws when the pin is missing', () {
      expect(
        () => replaceTdlibCommit('const x = 1;', newCommit),
        throwsStateError,
      );
    });

    test('throws when the pin appears twice', () {
      const content = """
const kTDLibCommit = '022d60202e446ad1287b9fb68e687c8a0760788b';
const kTDLibCommit = '022d60202e446ad1287b9fb68e687c8a0760788b';
""";
      expect(() => replaceTdlibCommit(content, newCommit), throwsStateError);
    });
  });

  group('replaceNativeRevision', () {
    test('replaces only the top-level source revision', () {
      const content = '''
source:
  type: git
  repository: https://github.com/tdlib/td.git
  revision: e0943d068ce90b5010f1aea946e6901e25b43bf6

steps:
  - id: checkout
          revision: 6f43aba0ddd5a9f52f39775d0141bd4363614020
''';
      final updated = replaceNativeRevision(content, newCommit);
      expect(updated, contains('  revision: $newCommit'));
      expect(
        updated,
        contains(
          '          revision: 6f43aba0ddd5a9f52f39775d0141bd4363614020',
        ),
      );
    });

    test('throws when the revision is missing', () {
      expect(
        () => replaceNativeRevision('source:\n  type: git\n', newCommit),
        throwsStateError,
      );
    });
  });
}
