import 'package:flutter/material.dart';
import 'package:tafeel_task/core/presentation/utils/generated/translation/translations.dart';

extension Translation on BuildContext {
  Translations get translation => Translations.of(this)!;
}
