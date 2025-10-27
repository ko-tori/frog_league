abstract final class Routes {
  static const home = '/';
  static const league = '/$leagueRelative';
  static const leagueRelative = 'league';
  static String leagueWithId(int id) => '$league/$id';
}
