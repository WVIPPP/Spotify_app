import 'package:flutter/material.dart';
import 'package:video_player_project/screens/file_pick_screen.dart';

import 'package:video_player_project/screens/tiktok_screen.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    print('Kelgan name ${settings.name}');
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (context) => TiktokScreen());
      case '/detail':
        return MaterialPageRoute(builder: (context) => SizedBox());
        case '/pick_file':
        return MaterialPageRoute(builder: (context) => FilePickScreen());
      default:
        return MaterialPageRoute(
          builder: (context) => Center(child: Text('No such kind of page')),
        );
    }
  }
}


