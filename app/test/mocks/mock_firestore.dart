// Mockito mocks cannot satisfy @immutable constraints because Mock's internal
// fields are non-final, and test mocks need mutable state for tracking calls.
// Firestore classes are sealed, but Mockito requires `implements` for stubbing.
// ignore_for_file: subtype_of_sealed_class, must_be_immutable

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mockito/mockito.dart';

/// Mock of [FirebaseFirestore] for unit testing services.
///
/// Provides mock collection references that can be configured per test.
class MockFirebaseFirestore extends Mock implements FirebaseFirestore {
  @override
  CollectionReference<Map<String, dynamic>> collection(String collectionPath) => super.noSuchMethod(
        Invocation.method(#collection, <Object?>[collectionPath]),
        returnValue: MockCollectionReference(),
        returnValueForMissingStub: MockCollectionReference(),
      ) as CollectionReference<Map<String, dynamic>>;
}

/// Mock of [CollectionReference] for configuring query and document behavior.
///
/// Tracks the last data passed to [add] so tests can inspect what was written without using Mockito argument matchers
/// on non-nullable parameters.
class MockCollectionReference extends Mock implements CollectionReference<Map<String, dynamic>> {
  /// The most recent data map passed to [add], captured for test assertions.
  Map<String, dynamic>? lastAddedData;

  /// All data maps passed to [add] in order.
  final List<Map<String, dynamic>> addedData = <Map<String, dynamic>>[];

  /// The document reference that [add] returns. Configure this before calling the service method under test.
  MockDocumentReference addResult = MockDocumentReference();

  @override
  DocumentReference<Map<String, dynamic>> doc([String? path]) => super.noSuchMethod(
        Invocation.method(#doc, <Object?>[path]),
        returnValue: MockDocumentReference(),
        returnValueForMissingStub: MockDocumentReference(),
      ) as DocumentReference<Map<String, dynamic>>;

  @override
  Future<DocumentReference<Map<String, dynamic>>> add(
    Map<String, dynamic> data,
  ) async {
    lastAddedData = data;
    addedData.add(Map<String, dynamic>.from(data));
    return addResult;
  }

  @override
  Query<Map<String, dynamic>> where(
    Object field, {
    Object? isEqualTo,
    Object? isNotEqualTo,
    Object? isLessThan,
    Object? isLessThanOrEqualTo,
    Object? isGreaterThan,
    Object? isGreaterThanOrEqualTo,
    Object? arrayContains,
    Iterable<Object?>? arrayContainsAny,
    Iterable<Object?>? whereIn,
    Iterable<Object?>? whereNotIn,
    bool? isNull,
  }) =>
      super.noSuchMethod(
        Invocation.method(
          #where,
          <Object?>[field],
          <Symbol, Object?>{
            #isEqualTo: isEqualTo,
            #isNotEqualTo: isNotEqualTo,
            #isLessThan: isLessThan,
            #isLessThanOrEqualTo: isLessThanOrEqualTo,
            #isGreaterThan: isGreaterThan,
            #isGreaterThanOrEqualTo: isGreaterThanOrEqualTo,
            #arrayContains: arrayContains,
            #arrayContainsAny: arrayContainsAny,
            #whereIn: whereIn,
            #whereNotIn: whereNotIn,
            #isNull: isNull,
          },
        ),
        returnValue: MockQuery(),
        returnValueForMissingStub: MockQuery(),
      ) as Query<Map<String, dynamic>>;

  @override
  Query<Map<String, dynamic>> orderBy(
    Object field, {
    bool descending = false,
  }) =>
      super.noSuchMethod(
        Invocation.method(
          #orderBy,
          <Object?>[field],
          <Symbol, Object?>{#descending: descending},
        ),
        returnValue: MockQuery(),
        returnValueForMissingStub: MockQuery(),
      ) as Query<Map<String, dynamic>>;
}

/// Mock of [DocumentReference] for simulating reads and writes.
///
/// Tracks update calls so tests can inspect the data without typed matchers.
class MockDocumentReference extends Mock implements DocumentReference<Map<String, dynamic>> {
  /// The most recent data map passed to [update].
  Map<Object, Object?>? lastUpdateData;

  /// Whether [delete] was called.
  bool deleteWasCalled = false;

  @override
  String get id => super.noSuchMethod(
        Invocation.getter(#id),
        returnValue: 'mock_doc_id',
        returnValueForMissingStub: 'mock_doc_id',
      ) as String;

  @override
  CollectionReference<Map<String, dynamic>> collection(
    String collectionPath,
  ) =>
      super.noSuchMethod(
        Invocation.method(#collection, <Object?>[collectionPath]),
        returnValue: MockCollectionReference(),
        returnValueForMissingStub: MockCollectionReference(),
      ) as CollectionReference<Map<String, dynamic>>;

  @override
  Future<DocumentSnapshot<Map<String, dynamic>>> get([
    GetOptions? options,
  ]) =>
      super.noSuchMethod(
        Invocation.method(#get, <Object?>[options]),
        returnValue: Future<DocumentSnapshot<Map<String, dynamic>>>.value(
          MockDocumentSnapshot(),
        ),
        returnValueForMissingStub: Future<DocumentSnapshot<Map<String, dynamic>>>.value(
          MockDocumentSnapshot(),
        ),
      ) as Future<DocumentSnapshot<Map<String, dynamic>>>;

  @override
  Future<void> update(Map<Object, Object?> data) async {
    lastUpdateData = Map<Object, Object?>.from(data);
  }

  @override
  Future<void> delete() async {
    deleteWasCalled = true;
  }
}

/// Mock of [DocumentSnapshot] for simulating document reads.
class MockDocumentSnapshot extends Mock implements DocumentSnapshot<Map<String, dynamic>> {
  @override
  String get id => super.noSuchMethod(
        Invocation.getter(#id),
        returnValue: 'mock_doc_id',
        returnValueForMissingStub: 'mock_doc_id',
      ) as String;

  @override
  bool get exists => super.noSuchMethod(
        Invocation.getter(#exists),
        returnValue: false,
        returnValueForMissingStub: false,
      ) as bool;
}

/// Mock of [Query] for simulating collection queries.
class MockQuery extends Mock implements Query<Map<String, dynamic>> {
  @override
  Future<QuerySnapshot<Map<String, dynamic>>> get([GetOptions? options]) => super.noSuchMethod(
        Invocation.method(#get, <Object?>[options]),
        returnValue: Future<QuerySnapshot<Map<String, dynamic>>>.value(
          MockQuerySnapshot(),
        ),
        returnValueForMissingStub: Future<QuerySnapshot<Map<String, dynamic>>>.value(
          MockQuerySnapshot(),
        ),
      ) as Future<QuerySnapshot<Map<String, dynamic>>>;

  @override
  Query<Map<String, dynamic>> orderBy(
    Object field, {
    bool descending = false,
  }) =>
      super.noSuchMethod(
        Invocation.method(
          #orderBy,
          <Object?>[field],
          <Symbol, Object?>{#descending: descending},
        ),
        returnValue: MockQuery(),
        returnValueForMissingStub: MockQuery(),
      ) as Query<Map<String, dynamic>>;
}

/// Mock of [QuerySnapshot] for simulating query results.
class MockQuerySnapshot extends Mock implements QuerySnapshot<Map<String, dynamic>> {
  @override
  List<QueryDocumentSnapshot<Map<String, dynamic>>> get docs => super.noSuchMethod(
        Invocation.getter(#docs),
        returnValue: <QueryDocumentSnapshot<Map<String, dynamic>>>[],
        returnValueForMissingStub: <QueryDocumentSnapshot<Map<String, dynamic>>>[],
      ) as List<QueryDocumentSnapshot<Map<String, dynamic>>>;
}

/// Mock of [QueryDocumentSnapshot] for simulating individual query result rows.
class MockQueryDocumentSnapshot extends Mock implements QueryDocumentSnapshot<Map<String, dynamic>> {
  @override
  String get id => super.noSuchMethod(
        Invocation.getter(#id),
        returnValue: 'mock_doc_id',
        returnValueForMissingStub: 'mock_doc_id',
      ) as String;

  @override
  Map<String, dynamic> data() => super.noSuchMethod(
        Invocation.method(#data, <Object?>[]),
        returnValue: <String, dynamic>{},
        returnValueForMissingStub: <String, dynamic>{},
      ) as Map<String, dynamic>;
}
