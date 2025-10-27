/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'player.dart' as _i2;
import 'game.dart' as _i3;

abstract class League implements _i1.SerializableModel {
  League._({
    this.id,
    required this.name,
    required this.eventDate,
    this.location,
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// The name of the league.
  String name;

  /// The date of the league.
  DateTime eventDate;

  /// The location of the league.
  String? location;

  /// The list of players.
  List<_i2.Player> players;

  /// The list of courts used by the league.
  List<String> courts;

  /// The list of current games.
  List<_i3.Game> games;

  /// The list of completed games.
  List<_i3.Game> completedGames;

  /// Returns a shallow copy of this [League]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  League copyWith({
    int? id,
    String? name,
    DateTime? eventDate,
    String? location,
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
      'players': players.toJson(valueToJson: (v) => v.toJson()),
      'courts': courts.toJson(),
      'games': games.toJson(valueToJson: (v) => v.toJson()),
      'completedGames': completedGames.toJson(valueToJson: (v) => v.toJson()),
    };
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
    required List<_i2.Player> players,
    required List<String> courts,
    required List<_i3.Game> games,
    required List<_i3.Game> completedGames,
  }) : super._(
          id: id,
          name: name,
          eventDate: eventDate,
          location: location,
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
      players: players ?? this.players.map((e0) => e0.copyWith()).toList(),
      courts: courts ?? this.courts.map((e0) => e0).toList(),
      games: games ?? this.games.map((e0) => e0.copyWith()).toList(),
      completedGames: completedGames ??
          this.completedGames.map((e0) => e0.copyWith()).toList(),
    );
  }
}
