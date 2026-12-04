import 'package:cupertino_ui/cupertino_ui.dart';

/// Top-bar title naming where the user is working: Site › Building › Floor,
/// each with a small label so it reads at a glance in the field.
class LocationBreadcrumb extends StatelessWidget {
  const LocationBreadcrumb({super.key, required this.site, required this.building, required this.floor, this.project});
  final String site, building, floor;
  final String? project;

  @override
  Widget build(BuildContext context) {
    final label = TextStyle(fontSize: 10, fontWeight: FontWeight.w600, letterSpacing: .4, color: CupertinoColors.secondaryLabel.resolveFrom(context));
    const value = TextStyle(fontSize: 15, fontWeight: FontWeight.w600);
    final sep = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Icon(CupertinoIcons.chevron_right, size: 12, color: CupertinoColors.tertiaryLabel.resolveFrom(context)),
    );
    Widget part(String l, String v) => Flexible(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l, style: label, maxLines: 1),
            Text(v, style: value, maxLines: 1, overflow: TextOverflow.ellipsis),
          ]),
        );
    return Semantics(
      label: 'Site $site, building $building, floor $floor${project == null ? '' : ', project $project'}',
      excludeSemantics: true,
      child: Row(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: [
        part('SITE', site),
        sep,
        part('BUILDING', building),
        sep,
        part('FLOOR', floor),
      ]),
    );
  }
}
