import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/data/sqlite_habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/model/habit_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/data/quote_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/data/quote_web_service.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/quote_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/data/sqlite_studies_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/core/cloud/remote_store.dart';
import 'package:mobile_app_project/core/database/local_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

// -----------------------------------------------------------------------------
// Test doubles. The repositories only know the LocalStore and RemoteStore
// abstractions, so the tests can run without SQLite, Firebase or a phone.
// -----------------------------------------------------------------------------

class InMemoryLocalStore extends LocalStore {
  final Map<String, Map<String, Map<String, dynamic>>> _tables = {};

  Map<String, Map<String, dynamic>> _table(String name) =>
      _tables.putIfAbsent(name, () => {});

  @override
  Future<List<Map<String, dynamic>>> readAll(String table) async => [
        for (final item in _table(table).values)
          Map<String, dynamic>.from(item),
      ];

  @override
  Future<void> upsert(String table, String id, Map<String, dynamic> map) async {
    _table(table)[id] = Map<String, dynamic>.from(map);
  }

  @override
  Future<void> delete(String table, String id) async {
    _table(table).remove(id);
  }

  @override
  Future<bool> isEmpty(String table) async => _table(table).isEmpty;
}

class FakeRemoteStore implements RemoteStore {
  final Map<String, Map<String, Map<String, dynamic>>> data = {};

  Map<String, Map<String, dynamic>> collection(String name) =>
      data.putIfAbsent(name, () => {});

  @override
  Future<void> push(
    String collection,
    String id,
    Map<String, dynamic> map,
  ) async {
    this.collection(collection)[id] = Map<String, dynamic>.from(map);
  }

  @override
  Future<void> remove(String collection, String id) async {
    this.collection(collection).remove(id);
  }

  @override
  Future<List<Map<String, dynamic>>> pullAll(String collection) async => [
        for (final item in this.collection(collection).values)
          Map<String, dynamic>.from(item),
      ];
}

class FakeQuoteWebService extends QuoteWebService {
  int calls = 0;
  bool offline = false;

  @override
  Future<Quote> fetchToday(String dateKey) async {
    calls++;
    if (offline) throw Exception('no network');
    return Quote(text: 'Keep going', author: 'Someone', date: dateKey);
  }
}

Habit _habit(String id, String name) => Habit(
      id: id,
      name: name,
      iconKey: 'book',
      createdAt: DateTime(2026, 12, 1),
      cycleStart: DateTime(2026, 12, 1),
    );

Future<SharedPreferences> _prefs([Map<String, Object> initial = const {}]) async {
  SharedPreferences.setMockInitialValues(initial);
  return SharedPreferences.getInstance();
}

void main() {
  group('SqliteHabitRepository (LocalStore + RemoteStore)', () {
    late InMemoryLocalStore local;
    late FakeRemoteStore remote;
    late SharedPreferences prefs;

    setUp(() async {
      local = InMemoryLocalStore();
      remote = FakeRemoteStore();
      prefs = await _prefs();
    });

    Future<SqliteHabitRepository> create() =>
        SqliteHabitRepository.create(db: local, cloud: remote, prefs: prefs);

    test('saves a habit locally and copies it to the remote store', () async {
      final repository = await create();

      await repository.saveHabit(_habit('h1', 'Read'));

      expect((await local.readAll(Tables.habits)).single['name'], 'Read');
      expect(remote.collection(Tables.habits)['h1']?['name'], 'Read');
    });

    test('deleting removes the habit from both stores', () async {
      final repository = await create();
      await repository.saveHabit(_habit('h1', 'Read'));

      await repository.deleteHabit('h1');

      expect(await local.readAll(Tables.habits), isEmpty);
      expect(remote.collection(Tables.habits), isEmpty);
    });

    test('a new repository (app restart) sees the saved habits', () async {
      final first = await create();
      await first.saveHabit(_habit('h1', 'Read'));

      final second = await create();
      final habits = await second.watchHabits().first;

      expect(habits.map((habit) => habit.id), ['h1']);
    });

    test('pullFromCloud adds cloud-only habits and uploads local-only ones',
        () async {
      final repository = await create();
      await repository.saveHabit(_habit('local1', 'Local'));
      remote.collection(Tables.habits).clear();
      remote.collection(Tables.habits)['cloud1'] =
          _habit('cloud1', 'Cloud').toMap();

      await repository.pullFromCloud();

      final habits = await repository.watchHabits().first;
      expect(habits.map((habit) => habit.id).toSet(), {'local1', 'cloud1'});
      expect(remote.collection(Tables.habits).keys.toSet(), {'local1', 'cloud1'});
    });

    test('moves old shared_preferences habits into the database once',
        () async {
      prefs = await _prefs({
        'habits_v1': jsonEncode([_habit('old1', 'Old habit').toMap()]),
      });

      await create();
      final second = await create();

      final habits = await second.watchHabits().first;
      expect(habits.map((habit) => habit.id), ['old1']);
    });
  });

  group('SqliteStudiesRepository', () {
    test('saves and deletes homework, and keeps it after a restart', () async {
      final local = InMemoryLocalStore();
      final remote = FakeRemoteStore();
      final prefs = await _prefs();

      final repository = await SqliteStudiesRepository.create(
        db: local,
        cloud: remote,
        prefs: prefs,
      );

      await repository.saveHomework(
        Homework(
          id: 'w1',
          title: 'Exercises 4 to 7',
          subject: 'Mathematics',
          dueDate: DateTime(2026, 12, 14),
          createdAt: DateTime(2026, 12, 11),
        ),
      );
      expect(remote.collection(Tables.homeworks).containsKey('w1'), isTrue);

      final restarted = await SqliteStudiesRepository.create(
        db: local,
        cloud: remote,
        prefs: prefs,
      );
      expect((await restarted.watchHomeworks().first).single.title,
          'Exercises 4 to 7');

      await restarted.deleteHomework('w1');
      expect(await restarted.watchHomeworks().first, isEmpty);
      expect(remote.collection(Tables.homeworks), isEmpty);
    });
  });

  group('QuoteRepository (external service)', () {
    test('asks the service once a day, then uses the saved quote', () async {
      final service = FakeQuoteWebService();
      final repository = QuoteRepository(service, await _prefs());

      final first = await repository.getTodayQuote();
      final second = await repository.getTodayQuote();

      expect(first.text, 'Keep going');
      expect(second.text, 'Keep going');
      expect(service.calls, 1);
    });

    test('shows the last saved quote when the network fails', () async {
      final service = FakeQuoteWebService()..offline = true;
      final prefs = await _prefs({
        'daily_quote_v1': jsonEncode(
          const Quote(text: 'Old quote', author: 'B', date: '2000-01-01')
              .toMap(),
        ),
      });
      final repository = QuoteRepository(service, prefs);

      final quote = await repository.getTodayQuote();

      expect(quote.text, 'Old quote');
    });

    test('fails when offline and nothing is saved', () async {
      final service = FakeQuoteWebService()..offline = true;
      final repository = QuoteRepository(service, await _prefs());

      expect(repository.getTodayQuote(), throwsException);
    });
  });
}