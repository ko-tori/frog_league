/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import 'player.dart' as _i2;
import 'game.dart' as _i3;

abstract class League implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  League._({
    this.id,
    required this.name,
    required this.eventDate,
    this.location,
    this.clubId,
    required this.players,
    required this.courts,
    required this.games,
    required this.completedGames,
  });

  factory League({
    int? id,
    required String name,
    required DateTime eventDate,
    String? location,
    String? clubId,
    required List<_i2.Player> players,
    required List<String> courts,
    required List<_i3.Game> games,
    required List<_i3.Game> completedGames,
  }) = _LeagueImpl;

  factory League.fromJson(Map<String, dynamic> jsonSerialization) {
    return League(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      eventDate:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['eventDate']),
      location: jsonSerialization['location'] as String?,
      clubId: jsonSerialization['clubId'] as String?,
      players: (jsonSerialization['players'] as List)
          .map((e) => _i2.Player.fromJson((e as Map<String, dynamic>)))
          .toList(),
      courts: (jsonSerialization['courts'] as List)
          .map((e) => e as String)
          .toList(),
      games: (jsonSerialization['games'] as List)
          .map((e) => _i3.Game.fromJson((e as Map<String, dynamic>)))
          .toList(),
      completedGames: (jsonSerialization['completedGames'] as List)
          .map((e) => _i3.Game.fromJson((e as Map<String, dynamic>)))
          .toList(),
    );
  }

  static final t = LeagueTable();

  static const db = LeagueRepository._();

  @override
  int? id;

  /// The name of the league.
  String name;

  /// The date of the league.
  DateTime eventDate;

  /// The location of the league.
  String? location;

  /// The clubId of the hosting club.
  String? clubId;

  /// The list of players.
  List<_i2.Player> players;

  /// The list of courts used by the league.
  List<String> courts;

  /// The list of current games.
  List<_i3.Game> games;

  /// The list of completed games.
  List<_i3.Game> completedGames;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [League]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  League copyWith({
    int? id,
    String? name,
    DateTime? eventDate,
    String? location,
    String? clubId,
    List<_i2.Player>? players,
    List<String>? courts,
    List<_i3.Game>? games,
    List<_i3.Game>? completedGames,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'eventDate': eventDate.toJson(),
      if (location != null) 'location': location,
      if (clubId != null) 'clubId': clubId,
      'players': players.toJson(valueToJson: (v) => v.toJson()),
      'courts': courts.toJson(),
      'games': games.toJson(valueToJson: (v) => v.toJson()),
      'completedGames': completedGames.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'eventDate': eventDate.toJson(),
      if (location != null) 'location': location,
      'players': players.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'courts': courts.toJson(),
      'games': games.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'completedGames':
          completedGames.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  static LeagueInclude include() {
    return LeagueInclude._();
  }

  static LeagueIncludeList includeList({
    _i1.WhereExpressionBuilder<LeagueTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LeagueTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LeagueTable>? orderByList,
    LeagueInclude? include,
  }) {
    return LeagueIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(League.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(League.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LeagueImpl extends League {
  _LeagueImpl({
    int? id,
    required String name,
    required DateTime eventDate,
    String? location,
    String? clubId,
    required List<_i2.Player> players,
    required List<String> courts,
    required List<_i3.Game> games,
    required List<_i3.Game> completedGames,
  }) : super._(
          id: id,
          name: name,
          eventDate: eventDate,
          location: location,
          clubId: clubId,
          players: players,
          courts: courts,
          games: games,
          completedGames: completedGames,
        );

  /// Returns a shallow copy of this [League]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  League copyWith({
    Object? id = _Undefined,
    String? name,
    DateTime? eventDate,
    Object? location = _Undefined,
    Object? clubId = _Undefined,
    List<_i2.Player>? players,
    List<String>? courts,
    List<_i3.Game>? games,
    List<_i3.Game>? completedGames,
  }) {
    return League(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      eventDate: eventDate ?? this.eventDate,
      location: location is String? ? location : this.location,
      clubId: clubId is String? ? clubId : this.clubId,
      players: players ?? this.players.map((e0) => e0.copyWith()).toList(),
      courts: courts ?? this.courts.map((e0) => e0).toList(),
      games: games ?? this.games.map((e0) => e0.copyWith()).toList(),
      completedGames: completedGames ??
          this.completedGames.map((e0) => e0.copyWith()).toList(),
    );
  }
}

class LeagueTable extends _i1.Table<int?> {
  LeagueTable({super.tableRelation}) : super(tableName: 'leagues') {
    name = _i1.ColumnString(
      'name',
      this,
    );
    eventDate = _i1.ColumnDateTime(
      'eventDate',
      this,
    );
    location = _i1.ColumnString(
      'location',
      this,
    );
    clubId = _i1.ColumnString(
      'clubId',
      this,
    );
    players = _i1.ColumnSerializable(
      'players',
      this,
    );
    courts = _i1.ColumnSerializable(
      'courts',
      this,
    );
    games = _i1.ColumnSerializable(
      'games',
      this,
    );
    completedGames = _i1.ColumnSerializable(
      'completedGames',
      this,
    );
  }

  /// The name of the league.
  late final _i1.ColumnString name;

  /// The date of the league.
  late final _i1.ColumnDateTime eventDate;

  /// The location of the league.
  late final _i1.ColumnString location;

  /// The clubId of the hosting club.
  late final _i1.ColumnString clubId;

  /// The list of players.
  late final _i1.ColumnSerializable players;

  /// The list of courts used by the league.
  late final _i1.ColumnSerializable courts;

  /// The list of current games.
  late final _i1.ColumnSerializable games;

  /// The list of completed games.
  late final _i1.ColumnSerializable completedGames;

  @override
  List<_i1.Column> get columns => [
        id,
        name,
        eventDate,
        location,
        clubId,
        players,
        courts,
        games,
        completedGames,
      ];
}

class LeagueInclude extends _i1.IncludeObject {
  LeagueInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => League.t;
}

class LeagueIncludeList extends _i1.IncludeList {
  LeagueIncludeList._({
    _i1.WhereExpressionBuilder<LeagueTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(League.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => League.t;
}

class LeagueRepository {
  const LeagueRepository._();

  /// Returns a list of [League]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<League>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<LeagueTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LeagueTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LeagueTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<League>(
      where: where?.call(League.t),
      orderBy: orderBy?.call(League.t),
      orderByList: orderByList?.call(League.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [League] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<League?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<LeagueTable>? where,
    int? offset,
    _i1.OrderByBuilder<LeagueTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LeagueTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<League>(
      where: where?.call(League.t),
      orderBy: orderBy?.call(League.t),
      orderByList: orderByList?.call(League.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [League] by its [id] or null if no such row exists.
  Future<League?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<League>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [League]s in the list and returns the inserted rows.
  ///
  /// The returned [League]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<League>> insert(
    _i1.Session session,
    List<League> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<League>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [League] and returns the inserted row.
  ///
  /// The returned [League] will have its `id` field set.
  Future<League> insertRow(
    _i1.Session session,
    League row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<League>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [League]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<League>> update(
    _i1.Session session,
    List<League> rows, {
    _i1.ColumnSelections<LeagueTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<League>(
      rows,
      columns: columns?.call(League.t),
      transaction: transaction,
    );
  }

  /// Updates a single [League]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<League> updateRow(
    _i1.Session session,
    League row, {
    _i1.ColumnSelections<LeagueTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<League>(
      row,
      columns: columns?.call(League.t),
      transaction: transaction,
    );
  }

  /// Deletes all [League]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<League>> delete(
    _i1.Session session,
    List<League> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<League>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [League].
  Future<League> deleteRow(
    _i1.Session session,
    League row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<League>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<League>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<LeagueTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<League>(
      where: where(League.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<LeagueTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<League>(
      where: where?.call(League.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
