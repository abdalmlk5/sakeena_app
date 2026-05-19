import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

abstract class NumberHelper {
  static const _arabicDigits = [
    '٠',
    '١',
    '٢',
    '٣',
    '٤',
    '٥',
    '٦',
    '٧',
    '٨',
    '٩',
  ];

  static String format(int n, BuildContext context) {
    return formatString(n.abs().toString(), context);
  }

  static String formatString(String input, BuildContext context) {
    if (context.locale.languageCode != 'ar') return input;

    final buffer = StringBuffer();
    for (int i = 0; i < input.length; i++) {
      final char = input[i];
      final digit = int.tryParse(char);
      if (digit != null) {
        buffer.write(_arabicDigits[digit]);
      } else {
        buffer.write(char);
      }
    }
    return buffer.toString();
  }
}
