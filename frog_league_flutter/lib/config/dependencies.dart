import 'package:frog_league/repositories/league_repository.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:frog_league_client/frog_league_client.dart';

List<SingleChildWidget> get providers {
  return [
    Provider(create: (context) {
      // When you are running the app on a physical device, you need to set the
// server URL to the IP address of your computer. You can find the IP
// address by running `ipconfig` on Windows or `ifconfig` on Mac/Linux.
// You can set the variable when running or building your app like this:
// E.g. `flutter run --dart-define=SERVER_URL=https://api.example.com/`
      const serverUrlFromEnv = String.fromEnvironment('SERVER_URL');
      final serverUrl = serverUrlFromEnv.isEmpty
          ? 'http://$localhost:8080/'
          : serverUrlFromEnv;
      final client = Client(serverUrl)
        ..connectivityMonitor = FlutterConnectivityMonitor();
      return client;
    }),
    Provider(create: (context) => LeagueRepository(client: context.read()))
  ];
}
