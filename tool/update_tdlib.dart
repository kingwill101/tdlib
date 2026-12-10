import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';
import 'package:http/http.dart' as http;
import 'package:tdlib2/src/generator/build_config.dart';
import 'package:tdlib2/src/tdlib_source.dart';

const _defaultSchemaPath = 'tool/schema/td_api.tl';
const _defaultSourcePath = 'lib/src/tdlib_source.dart';
const _defaultNativeConfig = 'native_prebuilt.yaml';

final _shaPattern = RegExp(r'^[0-9a-f]{40}$');
final _tdlibCommitPattern = RegExp(r"const kTDLibCommit = '[0-9a-fA-F]+';");
final _nativeRevisionPattern = RegExp(r'^  revision: .*$', multiLine: true);

Future<void> main(List<String> arguments) async {
  final parser = ArgParser()
    ..addOption(
      'commit',
      help: 'TDLib commit hash or tag',
      defaultsTo: kTDLibCommit,
    )
    ..addOption(
      'schema-path',
      help: 'Path to td_api.tl',
      defaultsTo: _defaultSchemaPath,
    )
    ..addOption(
      'source-path',
      help: 'Path to the file pinning kTDLibCommit',
      defaultsTo: _defaultSourcePath,
    )
    ..addOption(
      'native-config',
      help: 'Path to native_prebuilt.yaml pinning source.revision',
      defaultsTo: _defaultNativeConfig,
    )
    ..addFlag(
      'skip-fetch',
      help: 'Use the existing schema file',
      negatable: false,
    )
    ..addFlag('help', abbr: 'h', help: 'Show usage', negatable: false);
  final results = parser.parse(arguments);

  if (results['help'] as bool) {
    stdout.writeln('''
Update the pinned TDLib schema, source pins, and regenerate the Dart API.

Usage: dart run tool/update_tdlib.dart [options]

${parser.usage}
''');
    return;
  }

  final commit = await _resolveCommit(results['commit'] as String);
  final schemaPath = results['schema-path'] as String;
  final schemaFile = File(schemaPath);

  if (!(results['skip-fetch'] as bool)) {
    final uri = Uri.parse(
      '$kTDLibRawBaseUrl/$commit/td/generate/scheme/td_api.tl',
    );
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw HttpException(
        'Failed to fetch td_api.tl: HTTP ${response.statusCode}',
        uri: uri,
      );
    }
    schemaFile.parent.createSync(recursive: true);
    schemaFile.writeAsStringSync(response.body);
  } else if (!schemaFile.existsSync()) {
    throw StateError('Schema does not exist: ${schemaFile.path}');
  }

  final sourceFile = File(results['source-path'] as String);
  sourceFile.writeAsStringSync(
    replaceTdlibCommit(sourceFile.readAsStringSync(), commit),
  );
  final nativeConfig = File(results['native-config'] as String);
  nativeConfig.writeAsStringSync(
    replaceNativeRevision(nativeConfig.readAsStringSync(), commit),
  );
  File('$schemaPath.commit').writeAsStringSync('$commit\n');
  writeBuildConfig(schemaPath: schemaPath);
  await _run('dart', ['run', 'build_runner', 'build']);
  stdout.writeln('Generated TDLib Dart API from $commit.');
}

/// Returns [content] with the pinned `kTDLibCommit` replaced by [commit].
String replaceTdlibCommit(String content, String commit) {
  final matches = _tdlibCommitPattern.allMatches(content).length;
  if (matches != 1) {
    throw StateError('Expected exactly one kTDLibCommit pin, found $matches.');
  }
  return content.replaceFirstMapped(
    _tdlibCommitPattern,
    (_) => "const kTDLibCommit = '$commit';",
  );
}

/// Returns [content] with the top-level `source.revision` replaced by
/// [commit]. The two-space indent matches only the `source:` block, not
/// nested step revisions.
String replaceNativeRevision(String content, String commit) {
  final matches = _nativeRevisionPattern.allMatches(content).length;
  if (matches != 1) {
    throw StateError('Expected exactly one source revision, found $matches.');
  }
  return content.replaceFirstMapped(
    _nativeRevisionPattern,
    (_) => '  revision: $commit',
  );
}

/// Resolves [ref] (a tag, branch, or full SHA) to a full commit SHA.
Future<String> _resolveCommit(String ref) async {
  if (_shaPattern.hasMatch(ref)) {
    return ref;
  }
  const headers = {'Accept': 'application/vnd.github+json'};
  for (final prefix in ['tags', 'heads']) {
    final uri = Uri.parse(
      'https://api.github.com/repos/tdlib/td/git/ref/$prefix/$ref',
    );
    final response = await http.get(uri, headers: headers);
    if (response.statusCode == 404) {
      continue;
    }
    if (response.statusCode != 200) {
      throw HttpException(
        'Failed to resolve $ref: HTTP ${response.statusCode}',
        uri: uri,
      );
    }
    final refObject = _jsonObject(response.body, uri)['object'];
    if (refObject is! Map<String, dynamic>) {
      throw FormatException('Unexpected GitHub response for $ref', uri);
    }
    var sha = _jsonString(refObject, 'sha', uri);
    if (refObject['type'] == 'tag') {
      final tagUri = Uri.parse(_jsonString(refObject, 'url', uri));
      final tagResponse = await http.get(tagUri, headers: headers);
      if (tagResponse.statusCode != 200) {
        throw HttpException(
          'Failed to dereference tag $ref: HTTP ${tagResponse.statusCode}',
          uri: tagUri,
        );
      }
      final target = _jsonObject(tagResponse.body, tagUri)['object'];
      if (target is! Map<String, dynamic>) {
        throw FormatException('Unexpected GitHub response for $ref', tagUri);
      }
      sha = _jsonString(target, 'sha', tagUri);
    }
    return sha;
  }
  throw StateError(
    'Could not resolve "$ref" to a TDLib commit. '
    'Pass a full commit SHA instead.',
  );
}

Map<String, dynamic> _jsonObject(String body, Uri uri) {
  final decoded = jsonDecode(body);
  if (decoded is! Map<String, dynamic>) {
    throw FormatException('Unexpected GitHub response', uri);
  }
  return decoded;
}

String _jsonString(Map<String, dynamic> object, String key, Uri uri) {
  final value = object[key];
  if (value is! String) {
    throw FormatException('Missing "$key" in GitHub response', uri);
  }
  return value;
}

Future<void> _run(String executable, List<String> arguments) async {
  final process = await Process.start(
    executable,
    arguments,
    mode: ProcessStartMode.inheritStdio,
    runInShell: Platform.isWindows,
  );
  final result = await process.exitCode;
  if (result != 0) {
    throw ProcessException(executable, arguments, 'Exited with code $result');
  }
}
