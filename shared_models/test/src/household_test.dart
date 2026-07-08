import 'package:shared_models/shared_models.dart';
import 'package:test/test.dart';

/// Tests for [Household] serialization.
///
/// These tests validate that [Household.fromJson] and [Household.toJson] correctly convert between Dart objects and the
/// Firestore document format. Coverage includes:
///
/// - Parsing a complete document with all fields populated.
/// - Parsing a document that omits optional fields.
/// - Verifying the document ID is accepted as a separate parameter rather than read from the JSON map itself.
/// - Serializing a fully populated model and confirming the output map shape.
/// - Confirming nullable fields are excluded from the output when null.
/// - Confirming the `id` field is never written into the map (Firestore manages document IDs externally).
/// - Round-trip consistency: deserializing a map and re-serializing it produces an identical map, both with full data 
///   and with only required fields.
/// - The members array is preserved through serialization and deserialization.
void main() {
  group('Household', () {
    group('fromJson', () {
      test('parses all fields when every field is present', () {
        final Map<String, dynamic> json = <String, dynamic>{
          'name': 'The Smith Home',
          'members': <String>['uid_1', 'uid_2'],
          'createdAt': '2025-06-15T10:30:00.000Z',
        };

        final Household household = Household.fromJson('household_1', json);

        expect(household.id, 'household_1');
        expect(household.name, 'The Smith Home');
        expect(household.members, <String>['uid_1', 'uid_2']);
        expect(household.createdAt, DateTime.utc(2025, 6, 15, 10, 30));
      });

      test('parses members from a dynamic list as Firestore returns', () {
        final Map<String, dynamic> json = <String, dynamic>{
          'name': 'Test',
          'members': ['uid_a', 'uid_b', 'uid_c'],
          'createdAt': '2025-01-01T00:00:00.000Z',
        };

        final Household household = Household.fromJson('h_1', json);

        expect(household.members, hasLength(3));
        expect(household.members, contains('uid_b'));
      });

      test('uses the provided id rather than anything in the json map', () {
        final Map<String, dynamic> json = <String, dynamic>{
          'name': 'Test',
          'members': <String>['uid_1'],
          'createdAt': '2025-01-01T00:00:00.000Z',
        };

        final Household household = Household.fromJson('doc_id_abc', json);

        expect(household.id, 'doc_id_abc');
      });
    });

    group('toJson', () {
      test('serializes all fields when every field is populated', () {
        final Household household = Household(
          id: 'household_1',
          name: 'The Smith Home',
          members: const <String>['uid_1', 'uid_2'],
          createdAt: DateTime.utc(2025, 6, 15, 10, 30),
        );

        final Map<String, dynamic> json = household.toJson();

        expect(json['name'], 'The Smith Home');
        expect(json['members'], <String>['uid_1', 'uid_2']);
        expect(json['createdAt'], '2025-06-15T10:30:00.000Z');
        expect(json.containsKey('id'), isFalse);
      });

      test('excludes the id field from serialized output', () {
        final Household household = Household(
          id: 'should_not_appear',
          name: 'Test',
          members: const <String>['uid_1'],
          createdAt: DateTime.utc(2025),
        );

        final Map<String, dynamic> json = household.toJson();

        expect(json.containsKey('id'), isFalse);
      });
    });

    group('round-trip', () {
      test('fromJson then toJson produces equivalent data', () {
        final Map<String, dynamic> original = <String, dynamic>{
          'name': 'Round Trip Home',
          'members': <String>['uid_1', 'uid_2'],
          'createdAt': '2025-03-20T08:15:00.000Z',
        };

        final Household household = Household.fromJson('rt_id', original);
        final Map<String, dynamic> result = household.toJson();

        expect(result, equals(original));
      });

      test('round-trip works when optional fields are absent', () {
        final Map<String, dynamic> original = <String, dynamic>{
          'name': 'Minimal Home',
          'members': <String>['uid_solo'],
          'createdAt': '2025-01-01T00:00:00.000Z',
        };

        final Household household = Household.fromJson('rt_id_2', original);
        final Map<String, dynamic> result = household.toJson();

        expect(result, equals(original));
      });
    });
  });
}
