import 'dart:io';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import 'app.dart';
import 'data/db.dart';
import 'data/photos.dart';
import 'domain/session.dart';
import 'features/auth/sign_in_screen.dart';
import 'features/sync/backend.dart';
import 'features/sync/sync_service.dart';
import 'providers.dart';

// Backend settings come from build flags, never from source:
//   flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_PUBLISHABLE_KEY=...
// Without them the app runs in local-only mode (useful for demos and tests).
const _supabaseUrl = String.fromEnvironment('SUPABASE_URL');
const _supabaseKey = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  photoDirectory = Directory('${(await getApplicationDocumentsDirectory()).path}/photos');
  final db = AppDatabase();
  var deviceId = await db.getValue('deviceId');
  if (deviceId == null) {
    deviceId = const Uuid().v4();
    await db.setValue('deviceId', deviceId);
  }

  Backend backend = NoBackend();
  SupabaseClient? client;
  if (_supabaseUrl.isNotEmpty && _supabaseKey.isNotEmpty) {
    await Supabase.initialize(url: _supabaseUrl, publishableKey: _supabaseKey);
    client = Supabase.instance.client;
    backend = SupabaseBackend(client);
  }
  final sync = SyncService(db, backend);
  await sync.start();

  runApp(_Root(db: db, deviceId: deviceId, client: client, sync: sync));
}

class _Root extends StatefulWidget {
  const _Root({required this.db, required this.deviceId, required this.client, required this.sync});
  final AppDatabase db;
  final String deviceId;
  final SupabaseClient? client;
  final SyncService sync;
  @override
  State<_Root> createState() => _RootState();
}

class _RootState extends State<_Root> {
  @override
  Widget build(BuildContext context) {
    final client = widget.client;
    final user = client?.auth.currentUser;
    // Offline-first: a previously signed-in user keeps working offline even
    // if the session has expired; sync asks to sign in again when online.
    if (client != null && user == null) {
      return FieldSurveyApp(home: SignInScreen(client: client, onSignedIn: () => setState(() {})));
    }
    // Local-only mode (no backend) runs as admin. A signed-in user gets the role
    // in their account; a custom role resolves by code once roles have synced,
    // and an account with no role gets no permissions.
    final code = user?.appMetadata['role'] as String?;
    final role = user == null
        ? Role.admin
        : (Role.fromCode(code) ?? (code == null || code.isEmpty ? const Role('none', 'No role') : Role(code, code)));
    final session = AppSession(
      orgId: (user?.appMetadata['org_id'] as String?) ?? ynhhOrgId,
      userId: user?.id ?? 'local-admin',
      deviceId: widget.deviceId,
      role: role,
      displayName: (user?.userMetadata?['full_name'] as String?) ?? user?.email,
    );
    return ProviderScope(
      overrides: [
        dbProvider.overrideWithValue(widget.db),
        sessionProvider.overrideWithValue(session),
        syncServiceProvider.overrideWithValue(widget.sync),
      ],
      child: const FieldSurveyApp(home: HomeShell()),
    );
  }
}
