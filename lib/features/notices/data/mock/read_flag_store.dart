import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Saves the read flags on the phone so they survive an app restart.
///
/// Only flags the student changed are stored; the rest come from the JSON file.
class ReadFlagStore {
  const ReadFlagStore(this._prefs);

  static const _key = 'notice_read_flags';

  final SharedPreferences _prefs;

  Map<String, bool> load() {
    final raw = _prefs.getString(_key);
    if (raw == null) return {};
    return Map<String, bool>.from(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> save(Map<String, bool> flags) async {
    if (!await _prefs.setString(_key, jsonEncode(flags))) {
      throw StateError('Read flags were not written');
    }
  }
}
