/// Tests for [Asset] serialization.
///
/// These tests validate that [Asset.fromJson] and [Asset.toJson] correctly convert between Dart objects and the
/// Firestore document format. Coverage includes:
///
/// - Parsing a complete document with all required and optional fields.
/// - Parsing a document where every optional field is absent.
/// - Verifying the document ID is accepted as a separate parameter rather than
/// read from the JSON map itself.
/// - Serializing a fully populated model and confirming the output map shape.
/// - Confirming nullable fields are excluded from the output when null.
/// - Confirming the `id` field is never written into the map (Firestore manages
/// document IDs externally).
/// - Round-trip consistency: deserializing a map and re-serializing it produces
/// an identical map, both with all fields and with only required fields.
import 'package:shared_models/shared_models.dart';
import 'package:test/test.dart';

void main() {
  group('Asset', () {
    group('fromJson', () {
      test('parses all fields when every field is present', () {
        final Map<String, dynamic> json = <String, dynamic>{
          'householdId': 'household_1',
          'name': 'Upstairs HVAC',
          'description': 'Carrier 3-ton split system',
          'manufacturer': 'Carrier',
          'modelNumber': '24ACC636A003',
          'installDate': '2020-08-10T00:00:00.000Z',
          'createdAt': '2025-06-01T12:00:00.000Z',
        };

        final Asset asset = Asset.fromJson('asset_1', json);

        expect(asset.id, 'asset_1');
        expect(asset.householdId, 'household_1');
        expect(asset.name, 'Upstairs HVAC');
        expect(asset.description, 'Carrier 3-ton split system');
        expect(asset.manufacturer, 'Carrier');
        expect(asset.modelNumber, '24ACC636A003');
        expect(asset.installDate, DateTime.utc(2020, 8, 10));
        expect(asset.createdAt, DateTime.utc(2025, 6, 1, 12));
      });

      test('parses correctly when all optional fields are null', () {
        final Map<String, dynamic> json = <String, dynamic>{
          'householdId': 'household_2',
          'name': 'Garage Door',
          'createdAt': '2025-01-15T09:00:00.000Z',
        };

        final Asset asset = Asset.fromJson('asset_2', json);

        expect(asset.id, 'asset_2');
        expect(asset.householdId, 'household_2');
        expect(asset.name, 'Garage Door');
        expect(asset.description, isNull);
        expect(asset.manufacturer, isNull);
        expect(asset.modelNumber, isNull);
        expect(asset.installDate, isNull);
        expect(asset.createdAt, DateTime.utc(2025, 1, 15, 9));
      });

      test('uses the provided id rather than anything in the json map', () {
        final Map<String, dynamic> json = <String, dynamic>{
          'householdId': 'h1',
          'name': 'Roof',
          'createdAt': '2025-01-01T00:00:00.000Z',
        };

        final Asset asset = Asset.fromJson('doc_id_xyz', json);

        expect(asset.id, 'doc_id_xyz');
      });
    });

    group('toJson', () {
      test('serializes all fields when every field is populated', () {
        final Asset asset = Asset(
          id: 'asset_1',
          householdId: 'household_1',
          name: 'Upstairs HVAC',
          description: 'Carrier 3-ton split system',
          manufacturer: 'Carrier',
          modelNumber: '24ACC636A003',
          installDate: DateTime.utc(2020, 8, 10),
          createdAt: DateTime.utc(2025, 6, 1, 12),
        );

        final Map<String, dynamic> json = asset.toJson();

        expect(json['householdId'], 'household_1');
        expect(json['name'], 'Upstairs HVAC');
        expect(json['description'], 'Carrier 3-ton split system');
        expect(json['manufacturer'], 'Carrier');
        expect(json['modelNumber'], '24ACC636A003');
        expect(json['installDate'], '2020-08-10T00:00:00.000Z');
        expect(json['createdAt'], '2025-06-01T12:00:00.000Z');
        expect(json.containsKey('id'), isFalse);
      });

      test('excludes optional fields when they are null', () {
        final Asset asset = Asset(
          id: 'asset_2',
          householdId: 'household_2',
          name: 'Garage Door',
          createdAt: DateTime.utc(2025, 1, 15, 9),
        );

        final Map<String, dynamic> json = asset.toJson();

        expect(json.containsKey('description'), isFalse);
        expect(json.containsKey('manufacturer'), isFalse);
        expect(json.containsKey('modelNumber'), isFalse);
        expect(json.containsKey('installDate'), isFalse);
        expect(json['householdId'], 'household_2');
        expect(json['name'], 'Garage Door');
        expect(json['createdAt'], '2025-01-15T09:00:00.000Z');
      });

      test('excludes the id field from serialized output', () {
        final Asset asset = Asset(
          id: 'should_not_appear',
          householdId: 'h1',
          name: 'Test',
          createdAt: DateTime.utc(2025),
        );

        final Map<String, dynamic> json = asset.toJson();

        expect(json.containsKey('id'), isFalse);
      });
    });

    group('round-trip', () {
      test('fromJson then toJson produces equivalent data with all fields', () {
        final Map<String, dynamic> original = <String, dynamic>{
          'householdId': 'household_1',
          'name': 'Water Heater',
          'description': '50 gallon tank in basement',
          'manufacturer': 'Rheem',
          'modelNumber': 'PROG50-38N',
          'installDate': '2019-04-22T00:00:00.000Z',
          'createdAt': '2025-02-10T14:30:00.000Z',
        };

        final Asset asset = Asset.fromJson('rt_asset', original);
        final Map<String, dynamic> result = asset.toJson();

        expect(result, equals(original));
      });

      test('round-trip works when optional fields are absent', () {
        final Map<String, dynamic> original = <String, dynamic>{
          'householdId': 'household_2',
          'name': 'Front Door Lock',
          'createdAt': '2025-05-01T00:00:00.000Z',
        };

        final Asset asset = Asset.fromJson('rt_asset_2', original);
        final Map<String, dynamic> result = asset.toJson();

        expect(result, equals(original));
      });
    });
  });
}
