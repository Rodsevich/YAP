/// Compile-time facts about the app, filled in by the brick.
///
// A namespace, not a type: read as
// `DpConstants.appName`.
// ignore: avoid_classes_with_only_static_members
abstract final class DpConstants {
  /// Human-readable app name.
  static const String appName = 'Pokedex';

  /// Prefix every app-owned type is named with.
  static const String appPrefix = 'DP';

  /// Reverse-DNS bundle/application id.
  static const String appBundleId = 'com.draftea.DP';
}
