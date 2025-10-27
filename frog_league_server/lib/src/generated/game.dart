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

abstract class Game
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  Game._({
    required this.court,
    required this.t1p1,
    this.t1p2,
    required this.t2p1,
    this.t2p2,
    required this.t1score,
    required this.t2score,
  });

  factory Game({
    required String court,
    required _i2.Player t1p1,
    _i2.Player? t1p2,
    required _i2.Player t2p1,
    _i2.Player? t2p2,
    required int t1score,
    required int t2score,
  }) = _GameImpl;

  factory Game.fromJson(Map<String, dynamic> jsonSerialization) {
    return Game(
      court: jsonSerialization['court'] as String,
      t1p1: _i2.Player.fromJson(
          (jsonSerialization['t1p1'] as Map<String, dynamic>)),
      t1p2: jsonSerialization['t1p2'] == null
          ? null
          : _i2.Player.fromJson(
              (jsonSerialization['t1p2'] as Map<String, dynamic>)),
      t2p1: _i2.Player.fromJson(
          (jsonSerialization['t2p1'] as Map<String, dynamic>)),
      t2p2: jsonSerialization['t2p2'] == null
          ? null
          : _i2.Player.fromJson(
              (jsonSerialization['t2p2'] as Map<String, dynamic>)),
      t1score: jsonSerialization['t1score'] as int,
      t2score: jsonSerialization['t2score'] as int,
    );
  }

  /// The court the game is on.
  String court;

  /// The first player on the first team.
  _i2.Player t1p1;

  /// The second player on the first team.
  _i2.Player? t1p2;

  /// The first player on the second team.
  _i2.Player t2p1;

  /// The second player on the second team.
  _i2.Player? t2p2;

  /// The score of the first team.
  int t1score;

  /// The score fo the second team.
  int t2score;

  /// Returns a shallow copy of this [Game]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Game copyWith({
    String? court,
    _i2.Player? t1p1,
    _i2.Player? t1p2,
    _i2.Player? t2p1,
    _i2.Player? t2p2,
    int? t1score,
    int? t2score,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'court': court,
      't1p1': t1p1.toJson(),
      if (t1p2 != null) 't1p2': t1p2?.toJson(),
      't2p1': t2p1.toJson(),
      if (t2p2 != null) 't2p2': t2p2?.toJson(),
      't1score': t1score,
      't2score': t2score,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'court': court,
      't1p1': t1p1.toJsonForProtocol(),
      if (t1p2 != null) 't1p2': t1p2?.toJsonForProtocol(),
      't2p1': t2p1.toJsonForProtocol(),
      if (t2p2 != null) 't2p2': t2p2?.toJsonForProtocol(),
      't1score': t1score,
      't2score': t2score,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GameImpl extends Game {
  _GameImpl({
    required String court,
    required _i2.Player t1p1,
    _i2.Player? t1p2,
    required _i2.Player t2p1,
    _i2.Player? t2p2,
    required int t1score,
    required int t2score,
  }) : super._(
          court: court,
          t1p1: t1p1,
          t1p2: t1p2,
          t2p1: t2p1,
          t2p2: t2p2,
          t1score: t1score,
          t2score: t2score,
        );

  /// Returns a shallow copy of this [Game]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Game copyWith({
    String? court,
    _i2.Player? t1p1,
    Object? t1p2 = _Undefined,
    _i2.Player? t2p1,
    Object? t2p2 = _Undefined,
    int? t1score,
    int? t2score,
  }) {
    return Game(
      court: court ?? this.court,
      t1p1: t1p1 ?? this.t1p1.copyWith(),
      t1p2: t1p2 is _i2.Player? ? t1p2 : this.t1p2?.copyWith(),
      t2p1: t2p1 ?? this.t2p1.copyWith(),
      t2p2: t2p2 is _i2.Player? ? t2p2 : this.t2p2?.copyWith(),
      t1score: t1score ?? this.t1score,
      t2score: t2score ?? this.t2score,
    );
  }
}
