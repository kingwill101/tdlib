/// Normalizes a TDLib `database_directory` value for identity comparison.
///
/// TDLib locks `<database_directory>/td.binlog` (or `td_test.binlog` on the
/// test DC), so two spellings of the same directory must map to one key.
/// This is lexical only: duplicate separators, `.`/`..` segments and a
/// trailing separator are collapsed, and an empty value (which TDLib treats
/// as the current working directory) maps to `.`. It deliberately does not
/// resolve symlinks or make relative paths absolute.
String normalizeDatabaseDirectory(String directory) {
  var path = directory.trim().replaceAll('\\', '/');
  if (path.isEmpty) {
    path = '.';
  }

  final isAbsolute = path.startsWith('/');
  final segments = <String>[];
  for (final segment in path.split('/')) {
    if (segment.isEmpty || segment == '.') {
      continue;
    }
    if (segment == '..') {
      if (segments.isNotEmpty && segments.last != '..') {
        segments.removeLast();
      } else if (!isAbsolute) {
        segments.add(segment);
      }
      continue;
    }
    segments.add(segment);
  }

  if (segments.isEmpty) {
    return isAbsolute ? '/' : '.';
  }
  return '${isAbsolute ? '/' : ''}${segments.join('/')}';
}
