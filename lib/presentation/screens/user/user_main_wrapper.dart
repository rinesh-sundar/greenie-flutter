import 'package:flutter/material.dart';
import 'package:greenie/presentation/screens/user/find_vehicle_map_screen.dart';
import 'package:greenie/presentation/screens/user/user_dashboard_screen.dart';
import 'package:greenie/presentation/screens/user/user_profile_screen.dart';

class UserMainWrapper extends StatefulWidget {
  const UserMainWrapper({Key? key}) : super(key: key);

  @override
  _UserMainWrapperState createState() => _UserMainWrapperState();
}

class _UserMainWrapperState extends State<UserMainWrapper>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const UserDashboardScreen(),
    const FindVehicleMapScreen(),
    const UserProfileScreen(),
  ];

  final List<String> _appBarTitles = [
    'Dashboard',
    'Find Vehicle',
    'Profile'
  ];

  // Animation controller for FAB animation
  late AnimationController _fabController;
  late Animation<double> _fabAnimation;

  @override
  void initState() {
    super.initState();
    
    // Initialize animation controller for FAB
    _fabController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    
    _fabAnimation = CurvedAnimation(
      parent: _fabController,
      curve: Curves.easeInOut,
    );
    
    // Start with FAB visible if on map screen
    if (_currentIndex == 1) {
      _fabController.forward();
    }
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    // Animate FAB based on target screen
    if (index == 1) {
      _fabController.forward();
    } else {
      _fabController.reverse();
    }
    
    setState(() {
      _currentIndex = index;
    });
  }

  // Handle FAB press with different actions based on context
  void _onFabPressed() {
    if (_currentIndex == 1) {
      // Map screen action - find current location
      _showLocationOptions();
    }
  }

  void _showLocationOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Location Options',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.my_location, color: Colors.green),
              title: const Text('Find My Current Location'),
              onTap: () {
                Navigator.pop(context);
                // Implement current location functionality
              },
            ),
            ListTile(
              leading: const Icon(Icons.search, color: Colors.blue),
              title: const Text('Search for a Location'),
              onTap: () {
                Navigator.pop(context);
                // Implement location search functionality
              },
            ),
            ListTile(
              leading: const Icon(Icons.directions_car, color: Colors.orange),
              title: const Text('Find Nearest Vehicle'),
              onTap: () {
                Navigator.pop(context);
                // Implement nearest vehicle functionality
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Scaffold(
      appBar: _buildAppBar(theme, isDarkMode),
      body: SafeArea(
        child: _screens[_currentIndex],
      ),
      floatingActionButton: _buildFloatingActionButton(isDarkMode),
      bottomNavigationBar: _buildCustomBottomNavBar(theme, isDarkMode),
    );
  }

  AppBar _buildAppBar(ThemeData theme, bool isDarkMode) {
    return AppBar(
      title: Text(
        _appBarTitles[_currentIndex],
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: isDarkMode ? Colors.white : Colors.green.shade800,
        ),
      ),
      backgroundColor: isDarkMode ? Colors.green.shade900 : Colors.white,
      elevation: 2,
      iconTheme: IconThemeData(
        color: isDarkMode ? Colors.white : Colors.green.shade800,
      ),
      actions: _buildAppBarActions(),
    );
  }

  List<Widget> _buildAppBarActions() {
    if (_currentIndex == 0) {
      // Dashboard actions
      return [
        _buildNotificationButton(),
        _buildQrCodeButton(),
      ];
    } else if (_currentIndex == 2) {
      // Profile actions
      return [
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () {
            // Navigate to settings
          },
        ),
      ];
    }
    return [];
  }

  Widget _buildNotificationButton() {
    return Stack(
      children: [
        IconButton(
          icon: const Icon(Icons.notifications_none),
          onPressed: () {
            // Handle notifications
          },
        ),
        Positioned(
          right: 8,
          top: 8,
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(6),
            ),
            constraints: const BoxConstraints(
              minWidth: 12,
              minHeight: 12,
            ),
            child: const Text(
              '3',
              style: TextStyle(
                color: Colors.white,
                fontSize: 8,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQrCodeButton() {
    return IconButton(
      icon: const Icon(Icons.qr_code_scanner),
      onPressed: () {
        // Handle QR code scanning
      },
      tooltip: 'Scan QR Code',
    );
  }

  Widget _buildFloatingActionButton(bool isDarkMode) {
    return ScaleTransition(
      scale: _fabAnimation,
      child: FloatingActionButton(
        onPressed: _onFabPressed,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        tooltip: _currentIndex == 1 ? 'Find Location' : 'Add New',
        child: _currentIndex == 1
            ? const Icon(Icons.my_location, size: 28)
            : const Icon(Icons.add, size: 28),
      ),
    );
  }

  Widget _buildCustomBottomNavBar(ThemeData theme, bool isDarkMode) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        child: BottomAppBar(
          color: isDarkMode ? Colors.green.shade900 : Colors.white,
          shape: _currentIndex == 1 
              ? const CircularNotchedRectangle() 
              : null, // Only notch when FAB is visible
          notchMargin: 8,
          child: Container(
            constraints: const BoxConstraints(
              minHeight: kBottomNavigationBarHeight,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _buildNavItems(theme, isDarkMode),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildNavItems(ThemeData theme, bool isDarkMode) {
    // Only add space for FAB when on the map screen
    if (_currentIndex == 1) {
      return [
        _buildNavItem(0, Icons.dashboard, 'Dashboard', theme, isDarkMode),
        _buildNavItem(1, Icons.map, 'Find', theme, isDarkMode),
        _buildNavItem(2, Icons.person, 'Profile', theme, isDarkMode),
      ];
    } else {
      // Evenly distribute space when no FAB is present
      return [
        _buildNavItem(0, Icons.dashboard, 'Dashboard', theme, isDarkMode),
        _buildNavItem(1, Icons.map, 'Find', theme, isDarkMode),
        _buildNavItem(2, Icons.person, 'Profile', theme, isDarkMode),
      ];
    }
  }

  Widget _buildNavItem(int index, IconData icon, String label, ThemeData theme, bool isDarkMode) {
    final bool isSelected = _currentIndex == index;
    
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _onTabTapped(index),
          borderRadius: BorderRadius.circular(12),
          splashColor: Colors.green.withOpacity(0.2),
          highlightColor: Colors.green.withOpacity(0.1),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 6), // Reduced vertical padding
            constraints: const BoxConstraints(
              minWidth: 60,
              minHeight: 40, // Reduced minimum height to fit within constraints
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Ensure column takes minimum space
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Icon with constrained size
                SizedBox(
                  height: 24, // Fixed height for icon container
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.all(4), // Reduced padding
                    child: Icon(
                      icon,
                      size: 20, // Reduced icon size
                      color: isSelected
                          ? Colors.green
                          : isDarkMode
                              ? Colors.grey.shade400
                              : Colors.grey.shade600,
                    ),
                  ),
                ),
                const SizedBox(height: 2), // Reduced spacing
                // Text with constrained size
                SizedBox(
                  height: 16, // Fixed height for text container
                  child: FittedBox( // Use FittedBox to scale text to fit
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 10, // Smaller font size
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected
                            ? Colors.green
                            : isDarkMode
                                ? Colors.grey.shade400
                                : Colors.grey.shade600,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}