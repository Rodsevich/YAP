/// Single source of truth for widget keys used by integration tests.
///
/// Production code reads keys from here (e.g.
/// `Keys.pagePokemonDetailElevatedButtonEvolve`) and integration tests find
/// widgets with `$(Keys.pagePokemonDetailElevatedButtonEvolve)`. Never
/// duplicate raw key strings: change them only in this file.
///
/// Naming convention for entries:
/// `page<Page><WidgetType><WidgetName>` in camelCase, where `<Page>` is the
/// page name, `<WidgetType>` the widget class and `<WidgetName>` the
/// widget's role — e.g. `pagePokemonListListTilePokemon`: page `PokemonList`,
/// widget class `ListTile`, widget name `Pokemon`.
import 'package:flutter/foundation.dart';

/// Namespace of all widget keys used by integration tests. Never
/// instantiate: access entries as
/// `Keys.page<Page><WidgetType><WidgetName>`.
abstract final class Keys {
  /// Pokemon list page: the list tile of each pokemon.
  static const ValueKey<String> pagePokemonListListTilePokemon =
      ValueKey<String>('pagePokemonListListTilePokemon');

  /// Pokemon detail page: the button that evolves the displayed pokemon.
  static const ValueKey<String> pagePokemonDetailElevatedButtonEvolve =
      ValueKey<String>('pagePokemonDetailElevatedButtonEvolve');

  // In-file generation point (masonex): the ofde_feature brick injects the
  // key entries of each newly scaffolded feature here, via the snippet
  // marked `%keys%` in its __brick__.
  // @GenerateAfter('keys'): // {{new_page_key_entries}}
}
