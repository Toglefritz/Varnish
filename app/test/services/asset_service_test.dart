import 'package:app/services/asset/asset_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_models/shared_models.dart';

import '../mocks/mock_firestore.dart';

/// Tests for [AssetService] Firestore operations.
///
/// These tests validate that [AssetService] correctly:
///
/// - Creates an asset document in the correct household subcollection.
/// - Retrieves a single asset by document ID and parses it into an [Asset].
/// - Returns null when an asset does not exist.
/// - Queries all assets for a household ordered by creation date.
/// - Updates asset fields via partial document writes.
/// - Deletes asset documents from the subcollection.
void main() {
  late MockFirebaseFirestore mockFirestore;
  late MockCollectionReference mockHouseholdsCollection;
  late MockDocumentReference mockHouseholdDoc;
  late MockCollectionReference mockAssetsCollection;
  late AssetService service;

  setUp(() {
    mockFirestore = MockFirebaseFirestore();
    mockHouseholdsCollection = MockCollectionReference();
    mockHouseholdDoc = MockDocumentReference();
    mockAssetsCollection = MockCollectionReference();

    when(mockFirestore.collection('households')).thenReturn(mockHouseholdsCollection);
    when(mockHouseholdsCollection.doc('h_1')).thenReturn(mockHouseholdDoc);
    when(mockHouseholdDoc.collection('assets')).thenReturn(mockAssetsCollection);

    service = AssetService(firestore: mockFirestore);
  });

  group('AssetService - createAsset', () {
    test('adds a document to the household assets subcollection', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      when(mockDocRef.id).thenReturn('new_asset_id');
      mockAssetsCollection.addResult = mockDocRef;

      final Asset result = await service.createAsset(
        householdId: 'h_1',
        name: 'HVAC Unit',
        manufacturer: 'Carrier',
        modelNumber: 'ABC123',
      );

      expect(result.id, 'new_asset_id');
      expect(result.householdId, 'h_1');
      expect(result.name, 'HVAC Unit');
      expect(result.manufacturer, 'Carrier');
      expect(result.modelNumber, 'ABC123');
      expect(result.createdAt, isNotNull);

      final Map<String, dynamic> captured = mockAssetsCollection.lastAddedData!;
      expect(captured['householdId'], 'h_1');
      expect(captured['name'], 'HVAC Unit');
      expect(captured['manufacturer'], 'Carrier');
    });

    test('excludes optional fields when not provided', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      when(mockDocRef.id).thenReturn('a_id');
      mockAssetsCollection.addResult = mockDocRef;

      await service.createAsset(
        householdId: 'h_1',
        name: 'Garage Door',
      );

      final Map<String, dynamic> captured = mockAssetsCollection.lastAddedData!;
      expect(captured.containsKey('description'), isFalse);
      expect(captured.containsKey('manufacturer'), isFalse);
      expect(captured.containsKey('modelNumber'), isFalse);
      expect(captured.containsKey('installDate'), isFalse);
    });
  });

  group('AssetService - getAsset', () {
    test('returns an Asset when the document exists', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      final MockDocumentSnapshot mockSnapshot = MockDocumentSnapshot();

      when(mockAssetsCollection.doc('a_1')).thenReturn(mockDocRef);
      when(mockDocRef.get()).thenAnswer((_) async => mockSnapshot);
      when(mockSnapshot.exists).thenReturn(true);
      when(mockSnapshot.id).thenReturn('a_1');
      when(mockSnapshot.data()).thenReturn(<String, dynamic>{
        'householdId': 'h_1',
        'name': 'Roof',
        'createdAt': '2025-03-01T00:00:00.000Z',
      });

      final Asset? result = await service.getAsset(
        householdId: 'h_1',
        assetId: 'a_1',
      );

      expect(result, isNotNull);
      expect(result!.id, 'a_1');
      expect(result.name, 'Roof');
      expect(result.householdId, 'h_1');
    });

    test('returns null when the document does not exist', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      final MockDocumentSnapshot mockSnapshot = MockDocumentSnapshot();

      when(mockAssetsCollection.doc('missing')).thenReturn(mockDocRef);
      when(mockDocRef.get()).thenAnswer((_) async => mockSnapshot);
      when(mockSnapshot.exists).thenReturn(false);

      final Asset? result = await service.getAsset(
        householdId: 'h_1',
        assetId: 'missing',
      );

      expect(result, isNull);
    });
  });

  group('AssetService - getAssetsForHousehold', () {
    test('queries with orderBy and returns parsed assets', () async {
      final MockQuery mockQuery = MockQuery();
      final MockQuerySnapshot mockQuerySnapshot = MockQuerySnapshot();
      final MockQueryDocumentSnapshot mockDoc1 = MockQueryDocumentSnapshot();
      final MockQueryDocumentSnapshot mockDoc2 = MockQueryDocumentSnapshot();

      when(mockAssetsCollection.orderBy('createdAt', descending: true)).thenReturn(mockQuery);
      when(mockQuery.get()).thenAnswer((_) async => mockQuerySnapshot);
      when(mockQuerySnapshot.docs).thenReturn(
        <MockQueryDocumentSnapshot>[mockDoc1, mockDoc2],
      );

      when(mockDoc1.id).thenReturn('a_1');
      when(mockDoc1.data()).thenReturn(<String, dynamic>{
        'householdId': 'h_1',
        'name': 'Newer Asset',
        'createdAt': '2025-06-01T00:00:00.000Z',
      });

      when(mockDoc2.id).thenReturn('a_2');
      when(mockDoc2.data()).thenReturn(<String, dynamic>{
        'householdId': 'h_1',
        'name': 'Older Asset',
        'createdAt': '2025-01-01T00:00:00.000Z',
      });

      final List<Asset> result = await service.getAssetsForHousehold('h_1');

      expect(result, hasLength(2));
      expect(result[0].id, 'a_1');
      expect(result[0].name, 'Newer Asset');
      expect(result[1].id, 'a_2');
      expect(result[1].name, 'Older Asset');
    });
  });

  group('AssetService - updateAsset', () {
    test('sends only the provided fields to Firestore', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      when(mockAssetsCollection.doc('a_1')).thenReturn(mockDocRef);

      await service.updateAsset('h_1', 'a_1', name: 'Updated Name');

      expect(mockDocRef.lastUpdateData, isNotNull);
      expect(mockDocRef.lastUpdateData!['name'], 'Updated Name');
      expect(mockDocRef.lastUpdateData!.containsKey('description'), isFalse);
    });

    test('does not call Firestore when no fields are provided', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      when(mockAssetsCollection.doc('a_1')).thenReturn(mockDocRef);

      await service.updateAsset('h_1', 'a_1');

      expect(mockDocRef.lastUpdateData, isNull);
    });
  });

  group('AssetService - deleteAsset', () {
    test('calls delete on the asset document', () async {
      final MockDocumentReference mockDocRef = MockDocumentReference();
      when(mockAssetsCollection.doc('a_1')).thenReturn(mockDocRef);

      await service.deleteAsset(householdId: 'h_1', assetId: 'a_1');

      expect(mockDocRef.deleteWasCalled, isTrue);
    });
  });
}
