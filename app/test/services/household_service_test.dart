import 'package:app/services/household/household_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_models/shared_models.dart';

import '../mocks/mock_firestore.dart';

/// Tests for [HouseholdService] Firestore operations.
///
/// These tests validate that [HouseholdService] correctly:
///
/// - Creates a household document with the caller as the first member.
/// - Retrieves a household by document ID and parses it into a [Household].
/// - Returns null when a household does not exist.
/// - Queries households by member UID using array-contains.
/// - Updates household fields via partial document writes.
/// - Adds and removes members using Firestore array operations.
/// - Deletes household documents.
void main() {
  late MockFirebaseFirestore mockFirestore;
  late MockCollectionReference mockCollection;
  late HouseholdService service;

  setUp(() {
    mockFirestore = MockFirebaseFirestore();
    mockCollection = MockCollectionReference();
    when(mockFirestore.collection('households')).thenReturn(mockCollection);
    service = HouseholdService(firestore: mockFirestore);
  });

  group('HouseholdService - createHousehold', () {
    test('adds a document with the user as the first member', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      when(mockDocRef.id).thenReturn('new_household_id');
      mockCollection.addResult = mockDocRef;

      final Household result = await service.createHousehold(
        name: 'Test Home',
        userId: 'uid_1',
      );

      expect(result.id, 'new_household_id');
      expect(result.name, 'Test Home');
      expect(result.members, <String>['uid_1']);
      expect(result.createdAt, isNotNull);

      final Map<String, dynamic> captured = mockCollection.lastAddedData!;
      expect(captured['name'], 'Test Home');
      expect(captured['members'], <String>['uid_1']);
      expect(captured.containsKey('createdAt'), isTrue);
    });
  });

  group('HouseholdService - getHousehold', () {
    test('returns a Household when the document exists', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      final MockDocumentSnapshot mockSnapshot = MockDocumentSnapshot();

      when(mockCollection.doc('h_1')).thenReturn(mockDocRef);
      when(mockDocRef.get()).thenAnswer((_) async => mockSnapshot);
      when(mockSnapshot.exists).thenReturn(true);
      when(mockSnapshot.id).thenReturn('h_1');
      when(mockSnapshot.data()).thenReturn(<String, dynamic>{
        'name': 'Found Home',
        'members': <String>['uid_a'],
        'createdAt': '2025-01-01T00:00:00.000Z',
      });

      final Household? result = await service.getHousehold('h_1');

      expect(result, isNotNull);
      expect(result!.id, 'h_1');
      expect(result.name, 'Found Home');
      expect(result.members, <String>['uid_a']);
    });

    test('returns null when the document does not exist', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      final MockDocumentSnapshot mockSnapshot = MockDocumentSnapshot();

      when(mockCollection.doc('missing')).thenReturn(mockDocRef);
      when(mockDocRef.get()).thenAnswer((_) async => mockSnapshot);
      when(mockSnapshot.exists).thenReturn(false);

      final Household? result = await service.getHousehold('missing');

      expect(result, isNull);
    });
  });

  group('HouseholdService - getHouseholdsForUser', () {
    test('queries with arrayContains and returns parsed households', () async {
      final MockQuery mockQuery = MockQuery();
      final MockQuerySnapshot mockQuerySnapshot = MockQuerySnapshot();
      final MockQueryDocumentSnapshot mockDoc = MockQueryDocumentSnapshot();

      when(mockCollection.where('members', arrayContains: 'uid_x')).thenReturn(mockQuery);
      when(mockQuery.get()).thenAnswer((_) async => mockQuerySnapshot);
      when(mockQuerySnapshot.docs).thenReturn(
        <MockQueryDocumentSnapshot>[mockDoc],
      );
      when(mockDoc.id).thenReturn('h_abc');
      when(mockDoc.data()).thenReturn(<String, dynamic>{
        'name': 'User Home',
        'members': <String>['uid_x', 'uid_y'],
        'createdAt': '2025-06-01T00:00:00.000Z',
      });

      final List<Household> result = await service.getHouseholdsForUser('uid_x');

      expect(result, hasLength(1));
      expect(result.first.id, 'h_abc');
      expect(result.first.name, 'User Home');
      verify(mockCollection.where('members', arrayContains: 'uid_x')).called(1);
    });
  });

  group('HouseholdService - updateHousehold', () {
    test('sends only the provided fields to Firestore', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      when(mockCollection.doc('h_1')).thenReturn(mockDocRef);

      await service.updateHousehold('h_1', name: 'New Name');

      expect(mockDocRef.lastUpdateData, isNotNull);
      expect(mockDocRef.lastUpdateData!['name'], 'New Name');
    });

    test('does not call Firestore when no fields are provided', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      when(mockCollection.doc('h_1')).thenReturn(mockDocRef);

      await service.updateHousehold('h_1');

      expect(mockDocRef.lastUpdateData, isNull);
    });
  });

  group('HouseholdService - addMember', () {
    test('calls update on the household document', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      when(mockCollection.doc('h_1')).thenReturn(mockDocRef);

      await service.addMember('h_1', 'new_uid');

      expect(mockDocRef.lastUpdateData, isNotNull);
      expect(mockDocRef.lastUpdateData!.containsKey('members'), isTrue);
    });
  });

  group('HouseholdService - removeMember', () {
    test('calls update on the household document', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      when(mockCollection.doc('h_1')).thenReturn(mockDocRef);

      await service.removeMember('h_1', 'uid_to_remove');

      expect(mockDocRef.lastUpdateData, isNotNull);
      expect(mockDocRef.lastUpdateData!.containsKey('members'), isTrue);
    });
  });

  group('HouseholdService - deleteHousehold', () {
    test('calls delete on the household document', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      when(mockCollection.doc('h_1')).thenReturn(mockDocRef);

      await service.deleteHousehold('h_1');

      expect(mockDocRef.deleteWasCalled, isTrue);
    });
  });
}
