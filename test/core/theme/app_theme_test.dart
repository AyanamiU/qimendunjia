import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qimen/core/theme/app_theme.dart';

void main() {
  test('light theme uses OPPO Sans font', () {
    expect(AppTheme.light().textTheme.bodyMedium?.fontFamily, AppTheme.fontFamily);
  });

  test('light theme accepts custom seed color', () {
    final theme = AppTheme.light(seedColor: const Color(0xFF1565C0));

    expect(theme.colorScheme.primary, isNot(AppTheme.light().colorScheme.primary));
  });
}
