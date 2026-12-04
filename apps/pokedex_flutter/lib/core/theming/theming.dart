// THEMING LAYER barrel.
//
// This directory (`lib/core/theming/`) is the ONLY place allowed to declare
// colors, fonts and raw layout numbers. Everywhere else read them from the
// theme: `context.colors`, `context.text`, `context.tokens` (from `ofde`).
// The `ofde_lints` rules enforce this and are disabled inside this folder.
export 'base.dart';
export 'fonts.dart';
