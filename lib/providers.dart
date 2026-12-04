import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/db.dart';
import 'data/notes.dart';
import 'data/photos.dart';
import 'data/permissions_repo.dart';
import 'data/projects.dart';
import 'data/repository.dart';
import 'data/template_repo.dart';
import 'domain/session.dart';
import 'features/sync/sync_service.dart';

/// Overridden in main() once the database, session and sync are ready.
final dbProvider = Provider<AppDatabase>((ref) => throw UnimplementedError());
final sessionProvider = Provider<AppSession>((ref) => throw UnimplementedError());
final syncServiceProvider = Provider<SyncService>((ref) => throw UnimplementedError());

final repoProvider = Provider<Repository>((ref) => Repository(ref.watch(dbProvider), ref.watch(sessionProvider)));
final syncStateProvider = StreamProvider<SyncState>((ref) => ref.watch(syncServiceProvider).states);
final projectServiceProvider = Provider<ProjectService>((ref) => ProjectService(ref.watch(dbProvider), ref.watch(sessionProvider)));
final permissionsRepoProvider = Provider<PermissionsRepo>((ref) => PermissionsRepo(ref.watch(dbProvider), ref.watch(sessionProvider)));
final photoRepoProvider = Provider<PhotoRepo>((ref) => PhotoRepo(ref.watch(dbProvider), ref.watch(sessionProvider)));
final notesRepoProvider = Provider<NotesRepo>((ref) => NotesRepo(ref.watch(dbProvider), ref.watch(sessionProvider)));
final templateRepoProvider = Provider<TemplateRepo>((ref) => TemplateRepo(ref.watch(dbProvider), ref.watch(sessionProvider)));
