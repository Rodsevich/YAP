import 'package:ofde/ofde.dart';

/// Base of every repository: the data layer's only door to the backend.
/// Subclasses map entities to models and never leak transport types upwards.
abstract class DpRepo extends OfRepoDio {
  /// Binds the repository to the HTTP client it talks through.
  DpRepo(super.dio);
}
