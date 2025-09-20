import 'package:flutter/material.dart';
import 'package:greenie/presentation/screens/officer/officer_dashboard_screen.dart';
import 'package:greenie/presentation/screens/officer/officer_profile_screen.dart';
import 'package:greenie/presentation/screens/officer/trash_status_map_screen.dart';

class OfficerMainWrapper extends StatefulWidget {
  const OfficerMainWrapper({Key? key}) : super(key: key);

  @override
  _OfficerMainWrapperState createState() => _OfficerMainWrapperState();
}

class _OfficerMainWrapperState extends State<OfficerMainWrapper> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const OfficerDashboardScreen(),
    const TrashStatusMapScreen(),
    const OfficerProfileScreen(),
  ];

  final List<String> _appBarTitles = [
    'Officer Dashboard',
    'Trash Status Map',
    'My Profile'
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _appBarTitles[_currentIndex],
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : Colors.green.shade800,
          ),
        ),
        backgroundColor: isDarkMode ? Colors.green.shade900 : Colors.white,
        elevation: 1,
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.green.shade800,
        ),
        actions: _buildAppBarActions(),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      floatingActionButton: _currentIndex == 1 ? _buildMapFab() : null,
      bottomNavigationBar: _buildStandardBottomNavBar(theme, isDarkMode),
    );
  }

  List<Widget> _buildAppBarActions() {
    if (_currentIndex == 0) {
      // Dashboard actions
      return [
        IconButton(
          icon: const Icon(Icons.notifications_none),
          onPressed: () {
            // Handle notifications
          },
          tooltip: 'Notifications',
        ),
        IconButton(
          icon: const Icon(Icons.qr_code_scanner),
          onPressed: () {
            // Handle QR code scanning
          },
          tooltip: 'Scan QR Code',
        ),
      ];
    } else if (_currentIndex == 1) {
      // Map actions
      return [
        IconButton(
          icon: const Icon(Icons.filter_list),
          onPressed: () {
            // Handle map filters
          },
          tooltip: 'Filter Map',
        ),
        IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: () {
            // Handle refresh map data
          },
          tooltip: 'Refresh Data',
        ),
      ];
    }
    return [];
  }

  Widget _buildMapFab() {
    return FloatingActionButton(
      onPressed: () {
        // Handle map-specific action (e.g., current location, add report)
      },
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      tooltip: 'Current Location',
      child: const Icon(Icons.my_location, size: 28),
    );
  }

  Widget _buildStandardBottomNavBar(ThemeData theme, bool isDarkMode) {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: _onTabTapped,
      backgroundColor: isDarkMode ? Colors.green.shade900 : Colors.white,
      selectedItemColor: Colors.green,
      unselectedItemColor: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      items: [
        BottomNavigationBarItem(
          icon: _buildAnimatedIcon(Icons.dashboard, 0),
          activeIcon: _buildActiveIcon(Icons.dashboard, 0),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: _buildAnimatedIcon(Icons.map, 1),
          activeIcon: _buildActiveIcon(Icons.map, 1),
          label: 'Trash Map',
        ),
        BottomNavigationBarItem(
          icon: _buildAnimatedIcon(Icons.person, 2),
          activeIcon: _buildActiveIcon(Icons.person, 2),
          label: 'Profile',
        ),
      ],
    );
  }

  Widget _buildAnimatedIcon(IconData icon, int index) {
    return Icon(
      icon,
      color: _currentIndex == index ? Colors.green : Colors.grey.shade600,
    );
  }

  Widget _buildActiveIcon(IconData icon, int index) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.green),
    );
  }
}