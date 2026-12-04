part of 'base.dart';

// Serializable theme specs. Colors are ARGB ints (allowed only in this layer).
// Fields matching OfThemeSpec's defaults are left out on purpose.

/// The app's main/default theme spec.
const OfThemeSpec _mainSpec = OfThemeSpec(
  id: 'main',
  name: 'Main',
  seed: 0xFF6750A4,
  fontFamily: 'Poppins',
);

/// A cooler blue preset.
const OfThemeSpec _oceanSpec = OfThemeSpec(
  id: 'ocean',
  name: 'Ocean',
  seed: 0xFF1565C0,
  fontFamily: 'Poppins',
  borderRadius: 16,
  blendLevel: 14,
);

/// A warmer green preset.
const OfThemeSpec _forestSpec = OfThemeSpec(
  id: 'forest',
  name: 'Forest',
  seed: 0xFF2E7D32,
  fontFamily: 'Poppins',
  borderRadius: 8,
  blendLevel: 12,
);
