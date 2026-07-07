/// Represents a maintainable asset within a household.
///
/// An asset is any machine, system, or component in a home that requires regular maintenance or occasional repair.
/// Examples include HVAC systems, appliances, garage doors, roofs, and painted surfaces.
///
/// Each asset belongs to exactly one [Household], identified by [householdId].
class Asset {
  /// Firestore document ID for this asset.
  final String id;

  /// The ID of the [Household] that owns this asset.
  final String householdId;

  /// Short display name for the asset (e.g. "Upstairs HVAC", "Garage Door").
  final String name;

  /// Optional longer description of the asset, its location, or notes.
  final String? description;

  /// Manufacturer or brand name, if known.
  final String? manufacturer;

  /// Manufacturer's model number, if known.
  final String? modelNumber;

  /// Date the asset was installed or acquired by the household.
  final DateTime? installDate;

  /// Timestamp indicating when this asset record was first created.
  final DateTime createdAt;

  /// Creates an [Asset] with the given properties.
  const Asset({
    required this.id,
    required this.householdId,
    required this.name,
    required this.createdAt,
    this.description,
    this.manufacturer,
    this.modelNumber,
    this.installDate,
  });

  /// Constructs an [Asset] from a Firestore document map.
  ///
  /// The [id] is typically the Firestore document ID and is passed separately because Firestore does not include the
  /// document ID inside the data map.
  factory Asset.fromJson(String id, Map<String, dynamic> json) {
    return Asset(
      id: id,
      householdId: json['householdId'] as String,
      name: json['name'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      description: json['description'] as String?,
      manufacturer: json['manufacturer'] as String?,
      modelNumber: json['modelNumber'] as String?,
      installDate: json['installDate'] != null
          ? DateTime.parse(json['installDate'] as String)
          : null,
    );
  }

  /// Serializes this asset to a map suitable for Firestore storage.
  ///
  /// The [id] field is excluded because Firestore manages the document ID separately from the document data.
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'householdId': householdId,
      'name': name,
      'createdAt': createdAt.toIso8601String(),
      if (description != null) 'description': description,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (modelNumber != null) 'modelNumber': modelNumber,
      if (installDate != null) 'installDate': installDate!.toIso8601String(),
    };
  }
}
