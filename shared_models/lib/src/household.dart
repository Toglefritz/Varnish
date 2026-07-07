/// Represents a household that contains a collection of [Asset]s.
///
/// A household is the top-level organizational unit in the system. One or more users own or manage a household, and all
/// assets are scoped to a single household. The Firestore document ID serves as the household's unique identifier.
///
/// The [members] list contains Firebase Auth UIDs of users who have access to this household and its assets. Firestore
/// Security Rules use this list to authorize all read and write operations.
class Household {
  /// Firestore document ID for this household.
  final String id;

  /// Human-readable name for the household (e.g. "The Smith Home").
  final String name;

  /// Firebase Auth UIDs of users who own or manage this household.
  ///
  /// Security Rules require that the creating user is included in this list. At least one member must always be
  /// present.
  final List<String> members;

  /// Optional physical address of the household.
  final String? address;

  /// Timestamp indicating when this household was first created.
  final DateTime createdAt;

  /// Creates a [Household] with the given properties.
  const Household({
    required this.id,
    required this.name,
    required this.members,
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
      members: (json['members'] as List<dynamic>).cast<String>(),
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
      'members': members,
      'createdAt': createdAt.toIso8601String(),
      if (address != null) 'address': address,
    };
  }
}
