import 'package:frog_league_client/frog_league_client.dart';
import '../../../utils/result.dart';

class LeagueRepository {
  LeagueRepository({
    required Client client,
  }) : _client = client;

  final Client _client;

  Future<Result<League>> createLeague(String name, DateTime eventDate) async {
    try {
      return Result.ok(await _client.league.create(name, eventDate));
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<List<League>>> getLeagues() async {
    try {
      return Result.ok(await _client.league.getLeagues());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<League>> getLeague(int id) async {
    try {
      final league = await _client.league.getLeague(id);
      if (league == null) {
        return Result.error(Exception('League not found.'));
      }
      return Result.ok(league);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
