/// The shared 5-point condition scale (common FCA practice), plus N/A.
/// Admins can add other scales; reports compare like with like only
/// within one scale.
class RatingValue {
  const RatingValue(this.value, this.label, this.meaning, this.colorHex);
  final int value; // 0 = N/A (excluded from scores)
  final String label;
  final String meaning;
  final int colorHex;
  bool get excluded => value == 0;
}

class ConditionScale {
  const ConditionScale(this.id, this.name, this.values);
  final String id;
  final String name;
  final List<RatingValue> values;

  RatingValue? byValue(int? v) {
    for (final x in values) {
      if (x.value == v) return x;
    }
    return null;
  }

  static const standard = ConditionScale('scale-fca-5', 'Condition (5-point)', [
    RatingValue(5, 'Excellent', 'New or like new', 0xFF248A3D),
    RatingValue(4, 'Good', 'Minor wear, fully functional', 0xFF34C759),
    RatingValue(3, 'Fair', 'Visible wear, functional', 0xFFFFCC00),
    RatingValue(2, 'Poor', 'Damaged or failing', 0xFFFF9500),
    RatingValue(1, 'Critical', 'Failed, unsafe or non-functional', 0xFFFF3B30),
    RatingValue(0, 'N/A', 'Not present / not inspected', 0xFFAEAEB2),
  ]);

  List<Map<String, Object>> toJson() => [
        for (final v in values)
          {'value': v.value, 'label': v.label, 'meaning': v.meaning, 'color': v.colorHex},
      ];
}

/// Worst (lowest) rating among rated items, ignoring N/A.
/// Returns null when nothing is rated, 0 when everything is N/A.
int? worstRating(Iterable<int?> ratings) {
  final rated = ratings.whereType<int>().toList();
  if (rated.isEmpty) return null;
  final scored = rated.where((r) => r > 0);
  return scored.isEmpty ? 0 : scored.reduce((a, b) => a < b ? a : b);
}

enum Priority { immediate, shortTerm, longTerm }

extension PriorityLabel on Priority {
  String get code => switch (this) { Priority.immediate => 'immediate', Priority.shortTerm => 'short', Priority.longTerm => 'long' };
  String get label => switch (this) { Priority.immediate => 'Immediate', Priority.shortTerm => 'Short-term', Priority.longTerm => 'Long-term' };
  static Priority? parse(String? s) => switch (s?.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '')) {
        'immediate' => Priority.immediate,
        'short' || 'shortterm' => Priority.shortTerm,
        'long' || 'longterm' => Priority.longTerm,
        _ => null,
      };
}
