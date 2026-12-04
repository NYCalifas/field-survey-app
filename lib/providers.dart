import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/db.dart';
import 'data/repository.dart';
import 'domain/session.dart';
import 'features/sync/sync_service.dart';

/// Overridden in main() once the database, session and sync are ready.
final dbProvider = Provider<AppDatabase>((ref) => throw UnimplementedError());
final sessionProvider = Provider<AppSession>((ref) => throw UnimplementedError());
final syncServiceProvider = Provider<SyncService>((ref) => throw UnimplementedError());

final repoProvider = Provider<Repository>((ref) => Repository(ref.watch(dbProvider), ref.watch(sessionProvider)));
final syncStateProvider = StreamProvider<SyncState>((ref) => ref.watch(syncServiceProvider).states);
