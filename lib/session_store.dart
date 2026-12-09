import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the user's last inputs on this device so the next launch resumes
/// where they left off. Values must be JSON-encodable (strings, numbers,
/// booleans, null, and lists or maps of them). Nothing leaves the device.
///
/// Save after each committed change (a selection, a calculation, a list
/// edit), restore once in initState, and clear when the user resets.
class AppSessionStore {
  AppSessionStore._();

  static const _sessionKey = 'app.session.v1';

  /// Writes run one after another in call order, so the most recent save or
  /// clear is always the one left on disk.
  /// The last queued write, or null when no write is in flight.
  static Future<void>? _writes;

  /// Drops queued writes left over from an earlier test's fake-async zone,
  /// which would otherwise never complete and block later writes.
  @visibleForTesting
  static void resetWriteQueue() => _writes = null;

  static Future<void> _enqueue(Future<void> Function() write) {
    final previous = _writes;
    late final Future<void> next;
    next = (previous == null ? write() : previous.then((_) => write()))
        .whenComplete(() {
          if (identical(_writes, next)) _writes = null;
        });
    return _writes = next;
  }

  static Future<Map<String, Object?>?> load() async {
    try {
      final raw = await SharedPreferencesAsync().getString(_sessionKey);
      if (raw == null) {
        return null;
      }
      final decoded = jsonDecode(raw);
      return decoded is Map<String, Object?> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  static Future<void> save(Map<String, Object?> values) {
    // Encode now so later edits to [values] cannot change what is written.
    final String encoded;
    try {
      encoded = jsonEncode(values);
    } catch (_) {
      return _writes ?? Future<void>.value();
    }
    return _enqueue(() async {
      try {
        await SharedPreferencesAsync().setString(_sessionKey, encoded);
      } catch (_) {}
    });
  }

  static Future<void> clear() => _enqueue(() async {
    try {
      await SharedPreferencesAsync().remove(_sessionKey);
    } catch (_) {}
  });
}
