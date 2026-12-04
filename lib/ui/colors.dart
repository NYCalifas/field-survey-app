import 'package:cupertino_ui/cupertino_ui.dart';

import '../domain/rating_scale.dart';

/// The rating scale in use, with the admin's colours. Loaded from the
/// database at start-up and updated live when an admin (or sync) changes it.
final activeScale = ValueNotifier<ConditionScale>(ConditionScale.standard);

Color ratingColor(int? rating) {
  final v = activeScale.value.byValue(rating);
  return v == null ? CupertinoColors.systemGrey3 : Color(v.colorHex);
}

String ratingLabel(int? rating) => activeScale.value.byValue(rating)?.label ?? 'Not rated';

/// Text colour that stays readable on a rating fill (computed, so any
/// admin-chosen colour keeps a legible number).
Color onRating(int? rating) {
  final v = activeScale.value.byValue(rating);
  return v == null ? CupertinoColors.black : Color(textColorOn(v.colorHex));
}
