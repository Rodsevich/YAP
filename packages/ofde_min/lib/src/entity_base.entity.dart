abstract base class OfEntity {
  const OfEntity();

  /// This will be used by the classes that extends from OfEntity
  // ignore: avoid_unused_constructor_parameters
  const OfEntity.fromJson(Map<String, dynamic> json);
}
