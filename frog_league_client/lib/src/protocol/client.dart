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
import 'dart:async' as _i2;
import 'package:frog_league_client/src/protocol/league.dart' as _i3;
import 'protocol.dart' as _i4;

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointLeague extends _i1.EndpointRef {
  EndpointLeague(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'league';

  /// Returns a personalized greeting message: "Hello {name}".
  _i2.Future<_i3.League> create(
    String name,
    DateTime eventDate,
  ) =>
      caller.callServerEndpoint<_i3.League>(
        'league',
        'create',
        {
          'name': name,
          'eventDate': eventDate,
        },
      );

  _i2.Future<List<_i3.League>> getLeagues() =>
      caller.callServerEndpoint<List<_i3.League>>(
        'league',
        'getLeagues',
        {},
      );

  _i2.Future<_i3.League?> getLeague(int id) =>
      caller.callServerEndpoint<_i3.League?>(
        'league',
        'getLeague',
        {'id': id},
      );
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    _i1.AuthenticationKeyManager? authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )? onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
          host,
          _i4.Protocol(),
          securityContext: securityContext,
          authenticationKeyManager: authenticationKeyManager,
          streamingConnectionTimeout: streamingConnectionTimeout,
          connectionTimeout: connectionTimeout,
          onFailedCall: onFailedCall,
          onSucceededCall: onSucceededCall,
          disconnectStreamsOnLostInternetConnection:
              disconnectStreamsOnLostInternetConnection,
        ) {
    league = EndpointLeague(this);
  }

  late final EndpointLeague league;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {'league': league};

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {};
}
