import 'package:flutter/material.dart';
import 'package:frog_league/ui/league_selection/league_selection_viewmodel.dart';

class LeagueSelection extends StatelessWidget {
  const LeagueSelection({super.key, required this.viewModel});

  final LeagueSelectionViewmodel viewModel;

  @override
  Widget build(BuildContext context) {
    final leagues = viewModel.leagues;
    if (leagues.isEmpty) {
      return Text('No leagues found');
    }
    return ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: leagues.length,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            height: 50,
            color: Colors.amber,
            child: Center(child: Text('Entry ${leagues[index].name}')),
          );
        });
  }
}
