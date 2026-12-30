import 'package:ghumgham/pages/explore_page.dart';
import 'package:ghumgham/pages/fav_page.dart';
import 'package:ghumgham/pages/home_page.dart';
import 'package:ghumgham/pages/profile_page.dart';
import 'package:ghumgham/pages/vids_page.dart';
import 'package:material_ui/material_ui.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _selectedIndex = 2;

  final Color selectedColor = const Color(0xFF1976D2);
  final Color unselectedColor = const Color(0xFF78909C);
  final Color labelColor = const Color(0xFF263238);

  final Duration animationDuration = const Duration(milliseconds: 300);

  final List<Widget> lstBottomScreen = const [
    ProfilePage(),
    ExplorePage(),
    HomePage(),

    VidsPage(),

    FavPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FF),

      appBar: AppBar(
        title: const Text(
          'Dashboard',
          style: TextStyle(
            color: Color(0xFF1565C0),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1565C0),
        elevation: 0,
      ),

      body: lstBottomScreen[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,

        selectedItemColor: labelColor,
        unselectedItemColor: unselectedColor,

        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 11,
        ),

        showSelectedLabels: true,
        showUnselectedLabels: true,
        iconSize: 30,
        elevation: 12,

        items: [
          _buildNavItem(Icons.person, 'Profile', 0),
          _buildNavItem(Icons.explore, 'Explore', 1),
          _buildNavItem(Icons.home, 'Home', 2),
          _buildNavItem(Icons.video_library, 'Vids', 3),
          _buildNavItem(Icons.favorite, 'Fav', 4),
        ],

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(
    IconData icon,
    String label,
    int index,
  ) {
    final bool isSelected = _selectedIndex == index;

    return BottomNavigationBarItem(
      label: label,
      icon: AnimatedSlide(
        offset: isSelected ? const Offset(0, -0.20) : Offset.zero,
        duration: animationDuration,
        curve: Curves.easeOutBack,
        child: AnimatedContainer(
          duration: animationDuration,
          curve: Curves.easeOutBack,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isSelected ? selectedColor : Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: isSelected ? Colors.white : unselectedColor,
            size: 27,
          ),
        ),
      ),
    );
  }
}
