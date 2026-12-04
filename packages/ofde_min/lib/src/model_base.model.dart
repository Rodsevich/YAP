abstract base class OfModel {
  const OfModel();

  /// This will be use by the classes that extends from OfModel
  // ignore: avoid_unused_constructor_parameters
  const OfModel.fromJson(Map<String, dynamic> json);
}
