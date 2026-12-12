import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  Iterable<File> dartFiles() =>
      Directory('lib')
          .listSync(recursive: true)
          .whereType<File>()
          .where((file) => file.path.endsWith('.dart'));

  test('only main.dart and the data layer import the data layer', () {
    final offenders = [
      for (final file in dartFiles())
        if (!file.path.contains(RegExp(r'[\\/]data[\\/]|main\.dart$')) &&
            file.readAsStringSync().contains(RegExp(r"import '[^']*\bdata/")))
          file.path,
    ];
    expect(offenders, isEmpty);
  });

  test('English and Bangla have the same keys', () {
    Set<String> keys(Map<String, dynamic> map, [String prefix = '']) => {
      for (final MapEntry(:key, :value) in map.entries)
        if (value is Map<String, dynamic>)
          ...keys(value, '$prefix$key.')
        else
          '$prefix$key',
    };
    Set<String> load(String language) => keys(
      jsonDecode(File('assets/translations/$language.json').readAsStringSync())
          as Map<String, dynamic>,
    );
    expect(load('bn'), load('en'));
  });
}
