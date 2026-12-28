import 'package:ghumgham/pages/explore_page.dart';
import 'package:ghumgham/pages/fav_page.dart';
import 'package:ghumgham/pages/home_page.dart';
import 'package:ghumgham/pages/profile_page.dart';
import 'package:ghumgham/pages/vids_page.dart';
import 'package:material_ui/material_ui.dart';

class Dashboard extends StatefulWidget {
  const new({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final int _selectIndex = 0;
  final List<Widget> lstBottomScreen = [
    const HomePage(),
    const ExplorePage(),
    const VidsPage(),
    const ProfilePage(),
    const FavPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DashBoard'),
      ),
    );
  }
}
