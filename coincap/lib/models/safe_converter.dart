import 'dart:convert';

import 'package:sequence_processor/sequence_processor.dart';
import 'package:unicode/decomposer.dart';
import 'package:unicode/decomposers/canonical.dart';
import 'package:unicode/decomposers/circle.dart';
import 'package:unicode/decomposers/compat.dart';
import 'package:unicode/decomposers/final.dart';
import 'package:unicode/decomposers/font.dart';
import 'package:unicode/decomposers/fraction.dart';
import 'package:unicode/decomposers/initial.dart';
import 'package:unicode/decomposers/isolated.dart';
import 'package:unicode/decomposers/medial.dart';
import 'package:unicode/decomposers/narrow.dart';
import 'package:unicode/decomposers/no_break.dart';
import 'package:unicode/decomposers/small.dart';
import 'package:unicode/decomposers/square.dart';
import 'package:unicode/decomposers/sub.dart';
import 'package:unicode/decomposers/super.dart';
import 'package:unicode/decomposers/vertical.dart';
import 'package:unicode/decomposers/wide.dart';
import 'package:unicode/emoji/emoji.dart';
import 'package:unicode/unicode.dart';

final _decomposers = [
  InitialDecomposer(),
  IsolatedDecomposer(),
  MedialDecomposer(),
  NarrowDecomposer(),
  NoBreakDecomposer(),
  SmallDecomposer(),
  SquareDecomposer(),
  SubDecomposer(),
  SuperDecomposer(),
  VerticalDecomposer(),
  FontDecomposer(),
  WideDecomposer(),
  CircleDecomposer(),
  CanonicalDecomposer(),
  FinalDecomposer(),
  FractionDecomposer(),
  CompatDecomposer(),
];

// thanks to https://stackoverflow.com/a/79314653/1556011 for this
final _processor = () {
  final emojis = getUnicodeEmojiList();
  final processor = SequenceProcessor<int, Object>();
  for (final emoji in emojis) {
    processor.addSequence(emoji.codePoints, emoji);
  }

  const decomposer = CanonicalDecomposer();
  final mappingList = decomposer.getMappingList();
  for (var i = 0; i < mappingList.length; i++) {
    final mapping = mappingList[i];
    final sequence = mapping.$2;
    if (sequence.length > 1) {
      if (!processor.hasSequence(sequence)) {
        processor.addSequence(mapping.$2, mapping.$1);
      }
    }
  }

  return processor;
}();

String cleanEmoji(String text) {
  if (text.isEmpty) {
    return '';
  }

  final result = _processor.process(text.runes.toList());
  if (result.isEmpty) {
    return '';
  }

  return result
      .take(result.length - 1)
      .map((e) => e.data == null
      ? String.fromCharCode(e.element!)
      : String.fromCharCodes(e.sequence!))
      .join();
}

String SafeUnicode(String data) {
  // decompose then remove the emojis
  return cleanEmoji(
    decompose(
      utf8.decode(data.codeUnits, allowMalformed: true),
      _decomposers
    )
  );
}