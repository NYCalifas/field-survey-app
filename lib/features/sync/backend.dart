import 'dart:typed_data';

// Backend abstraction so the pilot's Supabase project can later move to a
// YNHH-owned account (or another provider) without touching the app.
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class Backend {
  bool get configured;
  Future<bool> signedIn();
  Future<void> upsert(String table, List<Map<String, dynamic>> rows);
  Future<void> delete(String table, List<String> ids);
  Future<List<Map<String, dynamic>>> changedSince(String table, DateTime? since);
  /// Private photo storage (bucket "photos", path {orgId}/{surveyId}/{id}.jpg).
  Future<void> uploadPhoto(String path, List<int> jpeg);
  Future<List<int>> downloadPhoto(String path);
}

/// Local-only mode (no backend configured): everything stays on the device.
class NoBackend implements Backend {
  @override
  bool get configured => false;
  @override
  Future<bool> signedIn() async => false;
  @override
  Future<void> upsert(String table, List<Map<String, dynamic>> rows) async {}
  @override
  Future<void> delete(String table, List<String> ids) async {}
  @override
  Future<List<Map<String, dynamic>>> changedSince(String table, DateTime? since) async => const [];
  @override
  Future<void> uploadPhoto(String path, List<int> jpeg) async {}
  @override
  Future<List<int>> downloadPhoto(String path) async => throw StateError('No backend configured');
}

class SupabaseBackend implements Backend {
  SupabaseBackend(this.client);
  final SupabaseClient client;

  @override
  bool get configured => true;

  @override
  Future<bool> signedIn() async => client.auth.currentSession != null;

  @override
  Future<void> upsert(String table, List<Map<String, dynamic>> rows) => client.from(table).upsert(rows);

  @override
  Future<void> delete(String table, List<String> ids) => client.from(table).delete().inFilter('id', ids);

  @override
  Future<void> uploadPhoto(String path, List<int> jpeg) => client.storage
      .from('photos')
      .uploadBinary(path, Uint8List.fromList(jpeg), fileOptions: const FileOptions(upsert: true, contentType: 'image/jpeg'));

  @override
  Future<List<int>> downloadPhoto(String path) => client.storage.from('photos').download(path);

  @override
  Future<List<Map<String, dynamic>>> changedSince(String table, DateTime? since) async {
    final out = <Map<String, dynamic>>[];
    const page = 1000;
    for (var from = 0;; from += page) {
      var q = client.from(table).select();
      if (since != null) q = q.gt('updated_at', since.toUtc().toIso8601String());
      final rows = await q.order('updated_at').range(from, from + page - 1);
      out.addAll(rows);
      if (rows.length < page) return out;
    }
  }
}
