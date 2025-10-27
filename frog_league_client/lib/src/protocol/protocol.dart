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
import 'game.dart' as _i2;
import 'league.dart' as _i3;
import 'player.dart' as _i4;
import 'package:frog_league_client/src/protocol/league.dart' as _i5;
export 'game.dart';
export 'league.dart';
export 'player.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    if (t == _i2.Game) {
      return _i2.Game.fromJson(data) as T;
    }
    if (t == _i3.League) {
      return _i3.League.fromJson(data) as T;
    }
    if (t == _i4.Player) {
      return _i4.Player.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Game?>()) {
      return (data != null ? _i2.Game.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.League?>()) {
      return (data != null ? _i3.League.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Player?>()) {
      return (data != null ? _i4.Player.fromJson(data) : null) as T;
    }
    if (t == List<_i4.Player>) {
      return (data as List).map((e) => deserialize<_i4.Player>(e)).toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i2.Game>) {
      return (data as List).map((e) => deserialize<_i2.Game>(e)).toList() as T;
    }
    if (t == List<_i5.League>) {
      return (data as List).map((e) => deserialize<_i5.League>(e)).toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i2.Game) {
      return 'Game';
    }
    if (data is _i3.League) {
      return 'League';
    }
    if (data is _i4.Player) {
      return 'Player';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Game') {
      return deserialize<_i2.Game>(data['data']);
    }
    if (dataClassName == 'League') {
      return deserialize<_i3.League>(data['data']);
    }
    if (dataClassName == 'Player') {
      return deserialize<_i4.Player>(data['data']);
    }
    return super.deserializeByClassName(data);
  }
}
