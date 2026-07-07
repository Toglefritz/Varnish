/// Represents a household that contains a collection of [Asset]s.
///
/// A household is the top-level organizational unit in the system. One or more users own or manage a household, and all
/// assets are scoped to a single household. The Firestore document ID serves as the household's unique identifier.
class Household {
  /// Firestore document ID for this household.
  final String id;

  /// Human-readable name for the household (e.g. "The Smith Home").
  final String name;

  /// Optional physical address of the household.
  final String? address;

  /// Timestamp indicating when this household was first created.
  final DateTime createdAt;

  /// Creates a [Household] with the given properties.
  const Household({
    required this.id,
    required this.name,
    required this.createdAt,
    this.address,
  });

  /// Constructs a [Household] from a Firestore document map.
  ///
  /// The [id] is typically the Firestore document ID and is passed separately because Firestore does not include the
  /// document ID inside the data map.
  factory Household.fromJson(String id, Map<String, dynamic> json) {
    return Household(
      id: id,
      name: json['name'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      address: json['address'] as String?,
    );
  }

  /// Serializes this household to a map suitable for Firestore storage.
  ///
  /// The [id] field is excluded because Firestore manages the document ID separately from the document data.
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      'createdAt': createdAt.toIso8601String(),
      if (address != null) 'address': address,
    };
  }
}
