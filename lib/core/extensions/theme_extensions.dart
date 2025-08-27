import 'package:book_store/core/ui/constants/border_radius.dart';
import 'package:book_store/core/ui/constants/breakpoints.dart';
import 'package:book_store/core/ui/constants/durations.dart';
import 'package:book_store/core/ui/constants/kit_colors_extension.dart';
import 'package:book_store/core/ui/constants/shadows.dart';
import 'package:book_store/core/ui/constants/spacing.dart';
import 'package:book_store/core/ui/constants/text_styles.dart';
import 'package:flutter/material.dart';

extension ThemeDataX on BuildContext {
  ThemeData get theme => Theme.of(this);

  CustomTextStyles get textStyles =>
      Theme.of(this).extension<CustomTextStyles>()!;

  KitColorsExtension get kitColors =>
      Theme.of(this).extension<KitColorsExtension>()!;

  CustomBorderRadius get borderRadius =>
      Theme.of(this).extension<CustomBorderRadius>()!;

  CustomBreakpoints get breakpoints =>
      Theme.of(this).extension<CustomBreakpoints>()!;

  CustomDurations get durations => CustomDurations.instance;

  CustomSpacing get spacing => CustomSpacing.instance;

  CustomShadows get shadows => Theme.of(this).extension<CustomShadows>()!;
}
