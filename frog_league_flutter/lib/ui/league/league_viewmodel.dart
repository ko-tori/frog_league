import 'package:flutter/foundation.dart';
import 'package:frog_league/repositories/league_repository.dart';
import 'package:frog_league/utils/command.dart';
import 'package:frog_league/utils/result.dart';
import 'package:frog_league_client/frog_league_client.dart';

class LeagueViewModel extends ChangeNotifier {
  LeagueViewModel({required LeagueRepository leagueRepository})
      : _leagueRepository = leagueRepository {
    loadLeague = Command1(_load);
  }

  final LeagueRepository _leagueRepository;
  late final Command1<void, int> loadLeague;

  late League _league;
  League get league => _league;

  Future<Result<void>> _load(id) async {
    final result = await _leagueRepository.getLeague(id);
    switch (result) {
      case Ok<League>():
        _league = result.value;
        notifyListeners();
      case Error<League>():
      // error
    }
    return result;
  }
}
