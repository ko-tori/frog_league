import 'package:flutter/foundation.dart';
import 'package:frog_league/repositories/league_repository.dart';
import 'package:frog_league/utils/command.dart';
import 'package:frog_league_client/frog_league_client.dart';
import '../../../utils/result.dart';

class LeagueSelectionViewmodel extends ChangeNotifier {
  LeagueSelectionViewmodel({required LeagueRepository leagueRepository})
      : _leagueRepository = leagueRepository {
    loadLeagues = Command0(_load);
  }

  final LeagueRepository _leagueRepository;
  late final Command0 loadLeagues;

  List<League> _leagues = [];
  List<League> get leagues => _leagues;

  Future<Result<void>> _load() async {
    final result = await _leagueRepository.getLeagues();
    switch (result) {
      case Ok<List<League>>():
        _leagues = result.value;
        notifyListeners();
      case Error<List<League>>():
      // error
    }
    return result;
  }
}
