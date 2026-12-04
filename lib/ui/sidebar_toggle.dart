import 'package:cupertino_ui/cupertino_ui.dart';

/// Whether the left sidebar (projects, buildings, units) is shown on wide
/// screens. Collapsing it gives the floor plan the full width while surveying.
/// Remembered per device (key `ui.sidebarCollapsed`).
final sidebarVisible = ValueNotifier<bool>(true);

/// Standard iPadOS "sidebar" button. Only shown where a sidebar exists (wide layouts).
class SidebarToggle extends StatelessWidget {
  const SidebarToggle({super.key});
  @override
  Widget build(BuildContext context) {
    if (MediaQuery.sizeOf(context).width < 900) return const SizedBox.shrink();
    return ValueListenableBuilder<bool>(
      valueListenable: sidebarVisible,
      builder: (context, visible, _) => Semantics(
        button: true,
        label: visible ? 'Hide sidebar' : 'Show sidebar',
        child: CupertinoButton(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          minimumSize: const Size(44, 44),
          onPressed: () => sidebarVisible.value = !visible,
          child: const Icon(CupertinoIcons.sidebar_left, size: 22),
        ),
      ),
    );
  }
}
