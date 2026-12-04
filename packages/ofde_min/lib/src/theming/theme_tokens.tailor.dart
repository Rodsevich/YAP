// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'theme_tokens.dart';

// **************************************************************************
// TailorAnnotationsGenerator
// **************************************************************************

mixin _$OfThemeTokensTailorMixin on ThemeExtension<OfThemeTokens> {
  double get spacing;
  double get radius;
  Color get brand;

  @override
  OfThemeTokens copyWith({double? spacing, double? radius, Color? brand}) {
    return OfThemeTokens(
      spacing: spacing ?? this.spacing,
      radius: radius ?? this.radius,
      brand: brand ?? this.brand,
    );
  }

  @override
  OfThemeTokens lerp(covariant ThemeExtension<OfThemeTokens>? other, double t) {
    if (other is! OfThemeTokens) return this as OfThemeTokens;
    return OfThemeTokens(
      spacing: t < 0.5 ? spacing : other.spacing,
      radius: t < 0.5 ? radius : other.radius,
      brand: Color.lerp(brand, other.brand, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OfThemeTokens &&
            const DeepCollectionEquality().equals(spacing, other.spacing) &&
            const DeepCollectionEquality().equals(radius, other.radius) &&
            const DeepCollectionEquality().equals(brand, other.brand));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(spacing),
      const DeepCollectionEquality().hash(radius),
      const DeepCollectionEquality().hash(brand),
    );
  }
}

extension OfThemeTokensBuildContextProps on BuildContext {
  OfThemeTokens get ofThemeTokens => Theme.of(this).extension<OfThemeTokens>()!;

  /// Base spacing unit; the [spacingXs]–[spacingXl] scale derives from it.
  double get spacing => ofThemeTokens.spacing;

  /// Base corner radius used across components.
  double get radius => ofThemeTokens.radius;

  /// Extra brand accent color not represented by the [ColorScheme].
  Color get brand => ofThemeTokens.brand;
}
