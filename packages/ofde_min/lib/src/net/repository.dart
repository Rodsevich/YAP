import 'package:dio/dio.dart' show Dio;
import 'package:flutter/foundation.dart' show objectRuntimeType;

/// Base of every repository: the data layer's only door to the backend.
sealed class OfRepo {
  const OfRepo();
}

/// A repository that talks HTTP through a [Dio] client.
/// Subclasses use the [dio] client directly.
class OfRepoDio extends OfRepo {
  /// {@macro Repo}
  const OfRepoDio(this.dio);

  /// The HTTP client the repo talks through.
  final Dio dio;

  String? get repoName => null;

  @override
  String toString() => repoName ?? objectRuntimeType(this, 'OfRepoDio');
}
