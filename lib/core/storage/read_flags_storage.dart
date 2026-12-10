import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'read_flags_storage.g.dart';

const _readIdsKey = 'notice_read_ids';

class ReadFlagsStorage {
  ReadFlagsStorage(this._prefs);

  final SharedPreferences _prefs;

  Set<String> readIds() {
    final raw = _prefs.getStringList(_readIdsKey) ?? const [];
    return raw.toSet();
  }

  Future<void> saveReadIds(Set<String> ids) {
    return _prefs.setStringList(_readIdsKey, ids.toList(growable: false));
  }
}

@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  throw UnimplementedError('sharedPreferences must be overridden in main');
}

@Riverpod(keepAlive: true)
ReadFlagsStorage readFlagsStorage(Ref ref) {
  return ReadFlagsStorage(ref.watch(sharedPreferencesProvider));
}
