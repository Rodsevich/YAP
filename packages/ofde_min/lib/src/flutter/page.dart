import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/widgets.dart' show MediaQuery;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:ofde/src/flutter/view.dart' show OfView;

typedef BlocProviderCreatingFunction = BlocProvider Function();

/// {@template docs_page}
/// A [OfPage] is a widget intended to be a full screen widget
/// that's the only thing usable as a Route..
/// You should extend this class for using Pages in your app
/// {@endtemplate}
///
@immutable
abstract base class OfPage<L10n> extends StatelessWidget {
  /// {@macro docs_page}
  const OfPage({super.key});

  /// The path of the page, used for routing and eventual URL params
  /// placeholding
  @mustBeOverridden
  String get path;

  /// This converts the path from '/page/pokedex' into 'page-pokedex'
  /// and from '/pokemon/:id' to 'pokemon-id'
  String get name {
    final pathName = (path.startsWith('/') ? path.substring(1) : path)
        .replaceAll('/', '-')
        .replaceAll(':', '');

    return pathName.isNotEmpty ? pathName : 'root';
  }

  List<OfView<L10n>> get views;

  @mustBeOverridden
  List<BlocProviderCreatingFunction> get blocProviders;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final view = processViewFor(views, width);
    final providers = blocProviders.map((p) => p()).toList();
    // `MultiBlocProvider` builds a `Nested` that asserts the list is not empty,
    // so pages whose blocs are all global (an empty [blocProviders]) would
    // crash. Skip the provider wrapper entirely in that case.
    if (providers.isEmpty) {
      return view;
    }
    return MultiBlocProvider(providers: providers, child: view);
  }

  /// Selects the view that best fits [width]: the widest one no wider than
  /// [width], falling back to the smallest declared view when none fit — which
  /// happens on the first frame, where the reported width can be 0 and a bare
  /// `lastWhere` would throw a [StateError].
  OfView<L10n> processViewFor(List<OfView<L10n>> views, double width) {
    assert(views.isNotEmpty, 'una OfPage debe declarar al menos un OfView');
    // El view más ancho que entra en [width]; si ninguno entra (p.ej. el primer
    // frame reporta 0), el más chico declarado. Los empates de ancho se
    // resuelven por orden de declaración (gana el primero), sin depender de que
    // `List.sort` sea estable — no lo es en Dart.
    var smallest = views.first;
    OfView<L10n>? best;
    for (final view in views) {
      final w = view.layoutSize.width;
      if (w < smallest.layoutSize.width) {
        smallest = view;
      }
      if (w <= width && (best == null || w > best.layoutSize.width)) {
        best = view;
      }
    }
    return best ?? smallest;
  }
}
