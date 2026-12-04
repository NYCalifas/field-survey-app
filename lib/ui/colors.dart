import 'package:cupertino_ui/cupertino_ui.dart';

import '../domain/rating_scale.dart';

Color ratingColor(int? rating) {
  final v = ConditionScale.standard.byValue(rating);
  return v == null ? CupertinoColors.systemGrey3 : Color(v.colorHex);
}

String ratingLabel(int? rating) => ConditionScale.standard.byValue(rating)?.label ?? 'Not rated';

/// Text colour that stays readable on a rating fill.
Color onRating(int? rating) => rating == 3 ? CupertinoColors.black : CupertinoColors.white;
