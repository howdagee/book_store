import 'package:flutter/material.dart';

/// A ThemeExtension for defining custom border radius values, inspired by
/// Tailwind CSS.
@immutable
class CustomBorderRadius extends ThemeExtension<CustomBorderRadius> {
  const CustomBorderRadius({
    this.none = BorderRadius.zero,
    this.smTop = const BorderRadius.vertical(top: Radius.circular(12)),
    this.mdTop = const BorderRadius.vertical(top: Radius.circular(24)),
    this.lgTop = const BorderRadius.vertical(top: Radius.circular(32)),
    this.sm = const BorderRadius.all(Radius.circular(12)),
    this.md = const BorderRadius.all(Radius.circular(24)),
    this.lg = const BorderRadius.all(Radius.circular(32)),
    this.full = const BorderRadius.all(Radius.circular(9999)),
  });

  /// 0
  final BorderRadius none;

  /// 12 - top only
  final BorderRadius smTop;

  /// 24 - top only
  final BorderRadius mdTop;

  /// 32 - top only
  final BorderRadius lgTop;

  /// 12
  final BorderRadius sm;

  /// 24
  final BorderRadius md;

  /// 32
  final BorderRadius lg;

  /// 9999
  final BorderRadius full;

  @override
  CustomBorderRadius copyWith({
    BorderRadius? none,
    BorderRadius? sm,
    BorderRadius? md,
    BorderRadius? lg,
    BorderRadius? xl,
    BorderRadius? xxl,
    BorderRadius? xxxl,
    BorderRadius? full,
  }) {
    return CustomBorderRadius(
      none: none ?? this.none,
      smTop: sm ?? smTop,
      mdTop: md ?? mdTop,
      lgTop: lg ?? lgTop,
      sm: xl ?? this.sm,
      md: xxl ?? this.md,
      lg: xxxl ?? this.lg,
      full: full ?? this.full,
    );
  }

  @override
  CustomBorderRadius lerp(ThemeExtension<CustomBorderRadius>? other, double t) {
    if (other is! CustomBorderRadius) return this;
    return CustomBorderRadius(
      none: BorderRadius.lerp(none, other.none, t)!,
      smTop: BorderRadius.lerp(smTop, other.smTop, t)!,
      mdTop: BorderRadius.lerp(mdTop, other.mdTop, t)!,
      lgTop: BorderRadius.lerp(lgTop, other.lgTop, t)!,
      sm: BorderRadius.lerp(sm, other.sm, t)!,
      md: BorderRadius.lerp(md, other.md, t)!,
      lg: BorderRadius.lerp(lg, other.lg, t)!,
      full: BorderRadius.lerp(full, other.full, t)!,
    );
  }
}
