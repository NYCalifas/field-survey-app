import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Email + password sign-in (admin-invited accounts; no public sign-up).
/// "Forgot password" sends a time-limited reset link by email.
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key, required this.client, required this.onSignedIn});
  final SupabaseClient client;
  final VoidCallback onSignedIn;
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _message;
  bool _busy = false;

  Future<void> _signIn() async {
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await widget.client.auth.signInWithPassword(email: _email.text.trim(), password: _password.text);
      widget.onSignedIn();
    } on AuthException catch (e) {
      setState(() => _message = e.message);
    } catch (_) {
      setState(() => _message = 'Could not reach the server. Check the connection and try again.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _reset() async {
    final email = _email.text.trim();
    if (email.isEmpty) {
      setState(() => _message = 'Enter your email first, then tap Forgot password.');
      return;
    }
    try {
      await widget.client.auth.resetPasswordForEmail(email);
    } catch (_) {}
    // Same message either way, so the screen doesn't reveal which emails have accounts.
    setState(() => _message = 'If $email has an account, a reset link is on its way.');
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: ListView(shrinkWrap: true, padding: const EdgeInsets.all(24), children: [
              const Icon(CupertinoIcons.building_2_fill, size: 56, color: CupertinoColors.activeBlue),
              const SizedBox(height: 12),
              const Text('Field Survey', textAlign: TextAlign.center, style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700)),
              const SizedBox(height: 24),
              CupertinoTextField(controller: _email, placeholder: 'Email', keyboardType: TextInputType.emailAddress, autofillHints: const [AutofillHints.email], autocorrect: false, padding: const EdgeInsets.all(14)),
              const SizedBox(height: 10),
              CupertinoTextField(controller: _password, placeholder: 'Password', obscureText: true, autofillHints: const [AutofillHints.password], padding: const EdgeInsets.all(14), onSubmitted: (_) => _signIn()),
              const SizedBox(height: 16),
              CupertinoButton.filled(onPressed: _busy ? null : _signIn, child: _busy ? const CupertinoActivityIndicator(color: CupertinoColors.white) : const Text('Sign in')),
              CupertinoButton(onPressed: _reset, child: const Text('Forgot password?')),
              if (_message != null) Text(_message!, textAlign: TextAlign.center, style: const TextStyle(color: CupertinoColors.systemOrange)),
              const SizedBox(height: 12),
              Text('Accounts are created by your administrator.', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: CupertinoColors.secondaryLabel.resolveFrom(context))),
            ]),
          ),
        ),
      ),
    );
  }
}
