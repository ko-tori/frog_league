import 'generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

// This is an example endpoint of your server. It's best practice to use the
// `Endpoint` ending of the class name, but it will be removed when accessing
// the endpoint from the client. I.e., this endpoint can be accessed through
// `client.greeting` on the client side.

// After adding or modifying an endpoint, you will need to run
// `serverpod generate` to update the server and client code.

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
class LeagueEndpoint extends Endpoint {
  // This method is called when the client calls the `hello` method on the
  // `greeting` endpoint.
  //
  // The `Session` parameter contains the context of the client request.
  // It provides access to the database and other server-side resources like
  // secrets from your password file, the cache, storage, and server-event
  // messaging.
  //
  // You can use any serializable type as a parameter or return type, read more
  // in the [docs](https://docs.serverpod.dev/concepts/working-with-endpoints).

  /// Returns a personalized greeting message: "Hello {name}".
  Future<League> create(
      Session session, String name, DateTime eventDate) async {
    final league = League(
        name: name,
        eventDate: eventDate,
        players: [],
        courts: [],
        games: [],
        completedGames: []);

    final leagueWithId = await League.db.insertRow(session, league);
    return leagueWithId;
  }

  Future<List<League>> getLeagues(Session session) async {
    return League.db.find(session,
        orderBy: (league) => league.eventDate, orderDescending: true);
  }

  Future<League?> getLeague(Session session, int id) async {
    return League.db.findById(session, id);
  }
}
