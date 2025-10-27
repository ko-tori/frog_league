import 'package:flutter/material.dart';
import 'package:frog_league/ui/league/league_viewmodel.dart';

class LeagueView extends StatelessWidget {
  const LeagueView({super.key, required this.viewModel});

  final LeagueViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Icon(Icons.abc);
  }
}

// class LeaguePage extends StatefulWidget {
//   @override
//   State<LeaguePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   League? league;
//   var selectedIndex = 0;
//   var appTitle = 'Frog League';

//   @override
//   Widget build(BuildContext context) {
//     if (league == null) {
//       return LeagueSelectionPage(setLeague: (value) {
//         setState(() {
//           league = value;
//         })
//       });
//     }

//     Widget page;
//     switch (selectedIndex) {
//       case 0:
//         page = GeneratorPage();
//         break;
//       case 1:
//         page = FavoritesPage();
//         break;
//       default:
//         throw UnimplementedError('no widget for $selectedIndex');
//     }

//     return LayoutBuilder(
//       builder: (context, constraints) {
//         return Scaffold(
//           appBar: AppBar(title: Text(appTitle)),
//           body: Row(
//             children: [
//               SafeArea(
//                 child: NavigationRail(
//                   extended: constraints.maxWidth >= 600, // ← Here.
//                   destinations: [
//                     NavigationRailDestination(
//                       icon: Icon(Icons.home),
//                       label: Text('Home'),
//                     ),
//                     NavigationRailDestination(
//                       icon: Icon(Icons.favorite),
//                       label: Text('Favorites'),
//                     ),
//                     NavigationRailDestination(
//                       icon: Icon(Icons.new_label),
//                       label: Text('test'),
//                     ),
//                   ],
//                   selectedIndex: selectedIndex,
//                   onDestinationSelected: (value) {
//                     setState(() {
//                       selectedIndex = value;
//                     });
//                   },
//                 ),
//               ),
//               Expanded(
//                 child: Container(
//                   color: Theme.of(context).colorScheme.primaryContainer,
//                   child: page,
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
