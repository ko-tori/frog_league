import 'package:frog_league/ui/league_selection/league_selection.dart';
import 'package:frog_league/ui/league_selection/league_selection_viewmodel.dart';
import 'package:frog_league/ui/league/league.dart';
import 'package:frog_league/ui/league/league_viewmodel.dart';
import 'package:go_router/go_router.dart';
import 'routes.dart';
import 'package:provider/provider.dart';

GoRouter router() => GoRouter(
        initialLocation: Routes.league,
        debugLogDiagnostics: true,
        // refreshListenable: authRepository,
        routes: [
          GoRoute(
              path: Routes.home,
              builder: (context, state) {
                final viewModel =
                    LeagueSelectionViewmodel(leagueRepository: context.read());
                return LeagueSelection(viewModel: viewModel);
              }),
          GoRoute(
              path: Routes.league,
              builder: (context, state) {
                final viewModel =
                    LeagueSelectionViewmodel(leagueRepository: context.read());
                return LeagueSelection(viewModel: viewModel);
              },
              routes: [
                GoRoute(
                    path: ':id',
                    builder: (context, state) {
                      final id = int.parse(state.pathParameters['id']!);
                      final viewModel =
                          LeagueViewModel(leagueRepository: context.read());
                      viewModel.loadLeague.execute(id);
                      return LeagueView(viewModel: viewModel);
                    })
              ]),
        ]);
