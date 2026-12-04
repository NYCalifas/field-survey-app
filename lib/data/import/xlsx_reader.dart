import 'dart:typed_data';
import 'package:excel/excel.dart';

/// Reads the first (or named) sheet of an .xlsx file as rows of plain values.
List<List<Object?>> readXlsxRows(Uint8List bytes, {String? sheet}) {
  final book = Excel.decodeBytes(bytes);
  final table = sheet != null ? book.tables[sheet] : book.tables.values.first;
  if (table == null) return const [];
  return [
    for (final row in table.rows)
      [
        for (final c in row)
          switch (c?.value) {
            null => null,
            TextCellValue(:final value) => value.text,
            IntCellValue(:final value) => value,
            DoubleCellValue(:final value) => value,
            BoolCellValue(:final value) => value,
            final other => other.toString(),
          },
      ],
  ];
}
