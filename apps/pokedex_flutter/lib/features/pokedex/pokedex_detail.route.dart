import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ofde/ofde.dart';
import 'package:pokedex_flutter/components/scaffold.dart';
import 'package:pokedex_flutter/core/page.dart';
import 'package:pokedex_flutter/core/views.dart';
import 'package:pokedex_flutter/features/pokedex/bloc/cubit.pokedex.dart';
import 'package:pokedex_flutter/features/pokedex/pokedex.model.dart';
import 'package:pokedex_flutter/l10n/l10n.dart';

/// The detail page of a single pokemon, reached from the list.
@RoutePage(name: 'RoutePokedexDetail')
final class PagePokedexDetail extends DpPage {
  /// Const constructor — the router builds this with the `:id` path param.
  const PagePokedexDetail({@PathParam('id') required this.id, super.key});

  /// Id of the pokemon to show.
  final int id;

  @override
  String get path => '/pokemon/:id';

  @override
  List<OfView<AppLocalizations>> get views => <OfView<AppLocalizations>>[
    PokemonDetailViewMobile(id: id),
    PokemonDetailViewDesktop(id: id),
  ];

  @override
  List<BlocProviderCreatingFunction> get blocProviders => <BlocProviderCreatingFunction>[];

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IntProperty('id', id));
  }
}

/// Phone-sized rendering of [PagePokedexDetail]: a single column.
final class PokemonDetailViewMobile extends DpViewMobile {
  /// Const constructor — [PagePokedexDetail] builds this.
  const PokemonDetailViewMobile({required this.id, super.key});

  /// Id of the pokemon to show.
  final int id;

  @override
  Widget buildOptimized(_, _, _, _, _) => _PokemonDetailView(id: id);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IntProperty('id', id));
  }
}

/// Wide rendering of [PagePokedexDetail]: image beside the info.
final class PokemonDetailViewDesktop extends DpViewDesktop {
  /// Const constructor — [PagePokedexDetail] builds this.
  const PokemonDetailViewDesktop({required this.id, super.key});

  /// Id of the pokemon to show.
  final int id;

  @override
  Widget buildOptimized(_, _, _, _, _) => Row(
    children: <Widget>[
      Expanded(child: _PokemonArtwork(id: id)),
      Expanded(child: _PokemonDetailView(id: id, showArtwork: false)),
    ],
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IntProperty('id', id));
  }
}

/// Loads the detail of [id] and renders it, whatever the breakpoint.
class _PokemonDetailView extends StatefulWidget {
  const _PokemonDetailView({required this.id, this.showArtwork = true});

  /// Id of the pokemon to show.
  final int id;

  /// Whether to render the artwork inside this widget (the desktop layout
  /// renders it in a sibling pane instead).
  final bool showArtwork;

  @override
  State<_PokemonDetailView> createState() => _PokemonDetailViewState();

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(IntProperty('id', id))
      ..add(DiagnosticsProperty<bool>('showArtwork', showArtwork));
  }
}

class _PokemonDetailViewState extends State<_PokemonDetailView> {
  @override
  void initState() {
    super.initState();
    _loadDetail(widget.id);
  }

  @override
  void didUpdateWidget(covariant _PokemonDetailView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.id != widget.id) {
      _loadDetail(widget.id);
    }
  }

  void _loadDetail(int id) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.id == id) {
        unawaited(context.read<CubitPokedex>().loadDetail(id));
      }
    });
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<CubitPokedex, BlocStatePokedex>(
    buildWhen: (BlocStatePokedex prev, BlocStatePokedex next) =>
        prev.runtimeType != next.runtimeType ||
        (next is BlocStatePokedexDetailLoaded && next.pokemon.id == widget.id),
    builder: (BuildContext context, BlocStatePokedex state) {
      final AppLocalizations l10n = context.l10n;
      late final Widget content;
      String title = l10n.pokemonDetailTitle;

      if (state is BlocStatePokedexError) {
        content = Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(l10n.errorWithMessage(state.message)),
            SizedBox(height: context.tokens.spacingMd),
            ElevatedButton(onPressed: () => context.router.back(), child: Text(l10n.goBack)),
          ],
        );
      } else if (state case BlocStatePokedexDetailLoaded(pokemon: final ModelPokemon p)
          when p.id == widget.id) {
        title = p.name;
        content = SingleChildScrollView(
          padding: EdgeInsets.all(context.tokens.spacingMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              if (widget.showArtwork) ...<Widget>[
                _PokemonArtwork(id: widget.id, pokemon: p),
                SizedBox(height: context.tokens.spacingLg),
              ],
              Text(
                p.name,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              Text(
                '#${p.id.toString().padLeft(3, '0')}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              SizedBox(height: context.tokens.spacingMd),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: context.tokens.spacingSm,
                children: p.types.map((String type) => Chip(label: Text(type))).toList(),
              ),
              if (p.height != null) ...<Widget>[
                SizedBox(height: context.tokens.spacingMd),
                Text('Height: ${p.height} dm'),
                Text('Weight: ${p.weight} hg'),
              ],
              if (p.stats.isNotEmpty) ...<Widget>[
                SizedBox(height: context.tokens.spacingMd),
                ...p.stats.map(
                  (ModelPokemonStat stat) => Row(
                    children: <Widget>[
                      SizedBox(width: 100, child: Text(stat.name)),
                      Expanded(child: LinearProgressIndicator(value: stat.value / 255)),
                      SizedBox(width: 40, child: Text('${stat.value}')),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      } else {
        content = const Center(child: CircularProgressIndicator());
      }

      return DpScaffold(appBarTitle: title, bodyContent: content);
    },
  );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IntProperty('id', widget.id));
  }
}

/// The pokemon's artwork, loading the detail if it is not there yet.
class _PokemonArtwork extends StatelessWidget {
  const _PokemonArtwork({required this.id, this.pokemon});

  /// Id of the pokemon whose artwork is shown.
  final int id;

  /// The loaded pokemon, if any.
  final ModelPokemon? pokemon;

  @override
  Widget build(BuildContext context) {
    final ModelPokemon? pokemon = this.pokemon;
    if (pokemon == null) {
      return BlocBuilder<CubitPokedex, BlocStatePokedex>(
        builder: (BuildContext context, BlocStatePokedex state) {
          if (state is BlocStatePokedexDetailLoaded &&
              state.pokemon.id == id) {
            return _buildArtwork(context, state.pokemon);
          }
          if (state is BlocStatePokedexError) {
            return const Icon(Icons.catching_pokemon, size: 96);
          }
          return const Center(child: CircularProgressIndicator());
        },
      );
    }
    return _buildArtwork(context, pokemon);
  }

  Widget _buildArtwork(BuildContext context, ModelPokemon pokemon) =>
      ConstrainedBox(
        constraints: BoxConstraints(maxHeight: 300.h, minHeight: 200.h),
        child: Padding(
          padding: EdgeInsets.all(context.tokens.spacingLg),
          child: Image.network(
            pokemon.imageUrl,
            fit: BoxFit.contain,
            errorBuilder:
                (BuildContext context, Object error, StackTrace? stackTrace) =>
                    const Icon(Icons.catching_pokemon, size: 96),
          ),
        ),
      );

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(IntProperty('id', id));
    properties.add(DiagnosticsProperty<ModelPokemon?>('pokemon', pokemon));
  }
}
