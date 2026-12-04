import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ofde/ofde.dart';
import 'package:pokedex_flutter/app/keys.dart';
import 'package:pokedex_flutter/app/router.dart';
import 'package:pokedex_flutter/components/icon_action.component.dart';
import 'package:pokedex_flutter/components/scaffold.dart';
import 'package:pokedex_flutter/core/page.dart';
import 'package:pokedex_flutter/core/views.dart';
import 'package:pokedex_flutter/features/pokedex/bloc/cubit.pokedex.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.model.dart';
import 'package:pokedex_flutter/l10n/l10n.dart';

/// The pokemon list page: the app's initial route.
@RoutePage(name: 'RoutePokedexList')
final class PagePokedexList extends DpPage {
  /// Const constructor — the router builds this.
  const PagePokedexList({super.key});

  @override
  String get path => '/pokemon';

  @override
  List<OfView<AppLocalizations>> get views => <OfView<AppLocalizations>>[
    const PokemonListViewMobile(),
    const PokemonListViewDesktop(),
  ];

  @override
  List<BlocProviderCreatingFunction> get blocProviders => <BlocProviderCreatingFunction>[];
}

/// Phone-sized rendering of [PagePokedexList]: a single-column list.
final class PokemonListViewMobile extends DpViewMobile {
  /// Const constructor — [PagePokedexList] builds this.
  const PokemonListViewMobile({super.key});

  @override
  Widget buildOptimized(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData themeData,
    Size layoutSize,
    Size currentSize,
  ) => _PokemonListBody(
    columns:
        currentSize.width ~/
        (layoutSize.width + 70 /* para q sea maximo una columna extra, sino pasa con 3 */ ),
    inheritedL10n: l10n,
  );
}

/// Wide rendering of [PagePokedexList]: a multi-column grid.
final class PokemonListViewDesktop extends DpViewDesktop {
  /// Const constructor — [PagePokedexList] builds this.
  const PokemonListViewDesktop({super.key});

  @override
  Widget buildOptimized(_, _, _, _, _) => const _PokemonListBody(columns: 4);
}

/// The scrollable pokedex: renders [state.pokemons] in [columns] and triggers
/// [CubitPokedex.loadNextPage] when the user scrolls near the end.
class _PokemonListBody extends StatefulWidget {
  const _PokemonListBody({required this.columns, this.inheritedL10n});

  final AppLocalizations? inheritedL10n;

  /// Grid columns for this breakpoint.
  final int columns;

  @override
  State<_PokemonListBody> createState() => _PokemonListBodyState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty<AppLocalizations?>('l10n', inheritedL10n))
      ..add(IntProperty('columns', columns));
  }
}

class _PokemonListBodyState extends State<_PokemonListBody> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final CubitPokedex cubit = context.read<CubitPokedex>();
        if (cubit.state is BlocStatePokedexInitial) {
          unawaited(cubit.loadFirstPage());
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<CubitPokedex, BlocStatePokedex>(
    // buildWhen: (BlocStatePokedex prev, BlocStatePokedex next) =>
    //     prev.pokemons != next.pokemons ||
    //     prev.isLoading != next.isLoading ||
    //     prev.runtimeType != next.runtimeType,
    builder: (BuildContext context, BlocStatePokedex state) {
      final AppLocalizations l10n = widget.inheritedL10n ?? context.l10n;
      late final Widget content;

      if (state is BlocStatePokedexError) {
        content = _ErrorView(
          message: state.message,
          onRetry: () => context.read<CubitPokedex>().loadFirstPage(isRetrying: true),
        );
      } else if (state.pokemons.isEmpty && state.isLoading) {
        content = const Center(child: CircularProgressIndicator());
      } else if (state.pokemons.isEmpty) {
        content = Center(child: Text(l10n.pokedexTitle));
      } else {
        content = GridView.builder(
          padding: EdgeInsets.all(context.tokens.spacingMd),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: widget.columns,
            childAspectRatio: 0.85,
          ),
          itemCount: state.pokemons.length + (state.hasReachedEnd ? 0 : 1),
          itemBuilder: (BuildContext context, int index) {
            if (index >= state.pokemons.length) {
              // Footer loader: reaching it triggers the next page.
              context.read<CubitPokedex>().loadNextPage();
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: const CircularProgressIndicator(),
                ),
              );
            }
            final ModelPokemon pokemon = state.pokemons[index];
            return _PokemonCard(
              pokemon: pokemon,
              onTap: () {
                unawaited(context.router.push(RoutePokedexDetail(id: pokemon.id)));
              },
            );
          },
        );
      }

      return DpScaffold(
        appBarTitle: l10n.pokedexTitle,
        appBarActions: <Widget>[
          DpIconAction(
            icon: Icons.refresh,
            label: l10n.refresh,
            onPressed: () => context.read<CubitPokedex>().loadFirstPage(isRetrying: true),
          ),
        ],
        bodyContent: content,
      );
    },
  );
}

/// One grid card of the pokedex list.
class _PokemonCard extends StatelessWidget {
  const _PokemonCard({required this.pokemon, required this.onTap});

  /// The pokemon to render.
  final ModelPokemon pokemon;

  /// Called when the card is tapped.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    key: Keys.pagePokemonListListTilePokemon,
    child: InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Expanded(
            child: Image.network(
              pokemon.imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) =>
                  const Icon(Icons.catching_pokemon),
            ),
          ),
          Text(pokemon.name, style: Theme.of(context).textTheme.titleMedium),
          Text(pokemon.idLabel, style: Theme.of(context).textTheme.bodySmall),
          SizedBox(height: context.tokens.spacingSm),
        ],
      ),
    ),
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty<ModelPokemon>('pokemon', pokemon))
      ..add(ObjectFlagProperty<VoidCallback>.has('onTap', onTap));
  }
}

/// The loading/error/empty states of the list.
class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  /// What went wrong, ready to render.
  final String message;

  /// Retry callback.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(l10n.errorWithMessage(message)),
          SizedBox(height: context.tokens.spacingMd),
          ElevatedButton(onPressed: onRetry, child: Text(l10n.retry)),
        ],
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(StringProperty('message', message))
      ..add(ObjectFlagProperty<VoidCallback>.has('onRetry', onRetry));
  }
}
