import 'dart:convert';
import 'dart:math' as math;

/// The shared 5-point condition scale (common FCA practice), plus N/A.
/// Admins can add other scales; reports compare like with like only
/// within one scale.
class RatingValue {
  const RatingValue(this.value, this.label, this.meaning, this.colorHex);

  RatingValue withColor(int argb) => RatingValue(value, label, meaning, argb);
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

  /// Admin-configured scale, as stored in rating_scales.values_json.
  /// Missing or bad entries fall back to the standard values.
  static ConditionScale fromStored(String id, String name, String valuesJson) {
    try {
      final list = (jsonDecode(valuesJson) as List).cast<Map<String, dynamic>>();
      return ConditionScale(id, name, [
        for (final v in list)
          RatingValue((v['value'] as num).toInt(), v['label'] as String, v['meaning'] as String? ?? '', (v['color'] as num).toInt()),
      ]);
    } catch (_) {
      return standard;
    }
  }

  ConditionScale withColors(Map<int, int> colorsByValue) => ConditionScale(id, name, [
        for (final v in values) colorsByValue.containsKey(v.value) ? v.withColor(colorsByValue[v.value]!) : v,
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

/// Weighted average of rated items, N/A (0) left out and the remaining
/// weights re-balanced. Returns null when nothing is rated, 0 when every
/// rated item is N/A. Falls back to the worst rating if all weights are 0.
double? weightedAverage(Iterable<(int?, double)> ratings) {
  final rated = [for (final (r, w) in ratings) if (r != null) (r, w)];
  if (rated.isEmpty) return null;
  final scored = [for (final (r, w) in rated) if (r > 0) (r, w < 0 ? 0.0 : w)];
  if (scored.isEmpty) return 0;
  final total = scored.fold<double>(0, (s, e) => s + e.$2);
  if (total <= 0) return worstRating(scored.map((e) => e.$1))!.toDouble();
  return scored.fold<double>(0, (s, e) => s + e.$1 * e.$2) / total;
}

/// Rounds an average to the nearest whole rating (half rounds up), 1..5.
int? roundRating(double? avg) => avg == null ? null : avg <= 0 ? 0 : (avg + 1e-9).round().clamp(1, 5);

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

// ---------- Colour accessibility (WCAG 2.2) ----------

double _channel(int c) {
  final s = c / 255.0;
  return s <= 0.03928 ? s / 12.92 : math.pow((s + 0.055) / 1.055, 2.4).toDouble();
}

/// Relative luminance of an ARGB colour.
double relativeLuminance(int argb) =>
    0.2126 * _channel((argb >> 16) & 0xFF) + 0.7152 * _channel((argb >> 8) & 0xFF) + 0.0722 * _channel(argb & 0xFF);

/// WCAG contrast ratio between two colours, 1 to 21.
double contrastRatio(int a, int b) {
  final la = relativeLuminance(a), lb = relativeLuminance(b);
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

/// Black or white, whichever reads better on [argb] (for the number on a dot).
int textColorOn(int argb) => contrastRatio(argb, 0xFF000000) >= contrastRatio(argb, 0xFFFFFFFF) ? 0xFF000000 : 0xFFFFFFFF;
