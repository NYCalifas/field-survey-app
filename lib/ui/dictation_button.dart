import 'dart:async';
import 'dart:io' show Platform;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_to_text.dart';

/// Microphone button for hands-free notes. Uses the device's own speech
/// recognition (Apple Speech on iPhone/iPad, Windows speech on laptops).
/// On iOS it asks for on-device recognition so dictation also works offline.
/// Spoken text is added after whatever is already in [controller].
class DictationButton extends StatefulWidget {
  const DictationButton({super.key, required this.controller, this.onChanged});
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  @override
  State<DictationButton> createState() => _DictationButtonState();
}

/// Closes the on-screen keyboard (tap outside a field, Done key, dictation).
void hideKeyboard() => FocusManager.instance.primaryFocus?.unfocus();

/// One recogniser per app: platform speech engines are single-session.
final _speech = SpeechToText();
bool? _available;

class _DictationButtonState extends State<DictationButton> {
  bool _listening = false;
  String _base = '';

  Future<void> _toggle() async {
    if (_listening) return _stop();
    _available ??= await _speech.initialize(onError: _onError, onStatus: _onStatus);
    if (_available != true) {
      _tell('Voice input is not available. Allow microphone and speech recognition for Space FCA in Settings.');
      return;
    }
    _base = widget.controller.text.trimRight();
    // Dictating needs no keyboard: close it so it doesn't cover the screen.
    hideKeyboard();
    setState(() => _listening = true);
    await _speech.listen(
      onResult: (r) {
        final spoken = r.recognizedWords.trim();
        if (spoken.isEmpty) return;
        final text = _base.isEmpty ? _sentence(spoken) : '$_base ${_sentence(spoken)}';
        widget.controller.value = TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length));
        widget.onChanged?.call(text);
      },
      listenOptions: SpeechListenOptions(
        partialResults: true,
        listenMode: ListenMode.dictation,
        pauseFor: const Duration(seconds: 4),
        listenFor: const Duration(minutes: 2),
        onDevice: Platform.isIOS,
        cancelOnError: true,
      ),
    );
  }

  static String _sentence(String s) => s[0].toUpperCase() + s.substring(1);

  Future<void> _stop() async {
    await _speech.stop();
    hideKeyboard();
    if (mounted) setState(() => _listening = false);
  }

  void _onStatus(String status) {
    if ((status == SpeechToText.doneStatus || status == SpeechToText.notListeningStatus) && mounted && _listening) {
      setState(() => _listening = false);
    }
  }

  void _onError(SpeechRecognitionError e) {
    if (mounted) setState(() => _listening = false);
    if (e.errorMsg.contains('no_match') || e.errorMsg.contains('speech_timeout')) return;
    _tell(e.errorMsg.contains('network') ? 'Voice input needs a connection on this device. Type the note, or try again online.' : 'Voice input stopped (${e.errorMsg}).');
  }

  void _tell(String msg) {
    if (!mounted) return;
    showCupertinoDialog(
      context: context,
      builder: (c) => CupertinoAlertDialog(content: Text(msg), actions: [CupertinoDialogAction(onPressed: () => Navigator.pop(c), child: const Text('OK'))]),
    );
  }

  @override
  void dispose() {
    if (_listening) _speech.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: _listening ? 'Stop dictation' : 'Dictate note',
        child: CupertinoButton(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          minimumSize: const Size(44, 44),
          onPressed: _toggle,
          child: Icon(_listening ? CupertinoIcons.mic_fill : CupertinoIcons.mic,
              color: _listening ? CupertinoColors.systemRed : CupertinoColors.activeBlue, size: 22),
        ),
      );
}

