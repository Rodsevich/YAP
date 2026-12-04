import 'package:ofde/ofde.dart';

export 'package:ofde/ofde.dart' show OfEntity, OfModel;

/// Base model for the application. A model is a data structure that represents
/// objects that are used in the application in the presentation and domain
/// layers only.
abstract base class DpModel<T extends OfModel> extends OfModel {
  /// Const constructor so models can be compile-time constants.
  const DpModel();
}

/// Base entity for the application. An entity is a data structure that lives in
/// the data layer. They must be mapped to a model to be used in the app, and
/// from a model to be sent to a server or so.
abstract base class DpEntity<T extends OfEntity> extends OfEntity {
  /// Const constructor so entities can be compile-time constants.
  const DpEntity();
}
