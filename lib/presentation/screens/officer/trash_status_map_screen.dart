import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

class TrashStatusMapScreen extends StatefulWidget {
  const TrashStatusMapScreen({Key? key}) : super(key: key);

  @override
  _TrashStatusMapScreenState createState() => _TrashStatusMapScreenState();
}

class _TrashStatusMapScreenState extends State<TrashStatusMapScreen> {
  bool _isMapView = true;
  LatLng? _userLocation;
  String _searchQuery = '';
  String _selectedFilter = 'all';
  final MapController _mapController = MapController();
  
  // Mock data for trash bins with different statuses
  final List<Map<String, dynamic>> _trashBins = [
    {
      'id': 'BIN-001',
      'address': '123 Main St, Kuniyamuthur', 
      'location': const LatLng(9.9175, 78.1188),
      'status': 'full',
      'priority': 'high',
      'lastEmptied': '3 days ago',
      'capacity': '95%',
      'type': 'Public Bin',
      'reports': 3
    },
    {
      'id': 'BIN-002',
      'address': '456 Park Ave, Kuniyamuthur', 
      'location': const LatLng(9.9282, 78.1298),
      'status': 'medium',
      'priority': 'medium',
      'lastEmptied': '1 day ago',
      'capacity': '65%',
      'type': 'Residential Bin',
      'reports': 1
    },
    {
      'id': 'BIN-003',
      'address': '789 Lake Rd, Kuniyamuthur', 
      'location': const LatLng(9.9320, 78.1225),
      'status': 'full',
      'priority': 'high',
      'lastEmptied': '4 days ago',
      'capacity': '90%',
      'type': 'Commercial Bin',
      'reports': 5
    },
    {
      'id': 'BIN-004',
      'address': '321 Garden St, Kuniyamuthur', 
      'location': const LatLng(9.9150, 78.1150),
      'status': 'low',
      'priority': 'low',
      'lastEmptied': '2 hours ago',
      'capacity': '30%',
      'type': 'Public Bin',
      'reports': 0
    },
    {
      'id': 'BIN-005',
      'address': '654 Market Rd, Kuniyamuthur', 
      'location': const LatLng(9.9350, 78.1250),
      'status': 'full',
      'priority': 'critical',
      'lastEmptied': '5 days ago',
      'capacity': '100%',
      'type': 'Commercial Bin',
      'reports': 8
    },
  ];

  @override
  void initState() {
    super.initState();
    _getUserLocation();
  }

  Future<void> _getUserLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best
      );
      setState(() {
        _userLocation = LatLng(position.latitude, position.longitude);
      });
    } catch (e) {
      print("Error getting location: $e");
    }
  }

  double _calculateDistance(LatLng point1, LatLng point2) {
    const Distance distance = Distance();
    return distance(point1, point2) / 1000; // Convert to kilometers
  }

  List<Map<String, dynamic>> get _filteredBins {
    return _trashBins.where((bin) {
      final matchesSearch = bin['address'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
                           bin['id'].toLowerCase().contains(_searchQuery.toLowerCase());
      
      final matchesFilter = _selectedFilter == 'all' || 
                           bin['status'].toLowerCase() == _selectedFilter.toLowerCase();
      
      return matchesSearch && matchesFilter;
    }).toList();
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'full':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.green;
      case 'critical':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'full':
        return Icons.delete;
      case 'medium':
        return Icons.delete_outline;
      case 'low':
        return Icons.delete_outline;
      case 'critical':
        return Icons.warning;
      default:
        return Icons.delete;
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredBins = _filteredBins;
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green.shade800,
        actions: [
          IconButton(
            icon: Icon(_isMapView ? Icons.list : Icons.map, color: Colors.white),
            onPressed: () {
              setState(() {
                _isMapView = !_isMapView;
              });
            },
            tooltip: _isMapView ? 'List View' : 'Map View',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and Filter Bar
          _buildSearchFilterBar(),
          // Map or List View
          Expanded(
            child: _isMapView ? _buildMapView(filteredBins) : _buildListView(filteredBins),
          ),
        ],
      ),
      floatingActionButton: _isMapView ? _buildMapControls() : null,
    );
  }

  Widget _buildSearchFilterBar() {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.green.shade50,
      child: Row(
        children: [
          // Search Field
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search bins...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          const SizedBox(width: 12),
          // Filter Dropdown
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list, color: Colors.green),
            onSelected: (value) {
              setState(() {
                _selectedFilter = value;
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'all', child: Text('All Bins')),
              const PopupMenuItem(value: 'full', child: Text('Full Bins')),
              const PopupMenuItem(value: 'medium', child: Text('Medium')),
              const PopupMenuItem(value: 'low', child: Text('Low')),
              const PopupMenuItem(value: 'critical', child: Text('Critical')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMapView(List<Map<String, dynamic>> bins) {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: _userLocation ?? const LatLng(9.9252, 78.1198),
        initialZoom: 14.0,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
          subdomains: const ['a', 'b', 'c'],
          userAgentPackageName: 'com.greenie.app',
        ),
        // User Location Marker
        if (_userLocation != null)
          MarkerLayer(
            markers: [
              Marker(
                width: 50.0,
                height: 50.0,
                point: _userLocation!,
                child: const Icon(
                  Icons.person_pin_circle,
                  color: Colors.blue,
                  size: 40.0,
                ),
              ),
            ],
          ),
        // Bin Markers - FIXED TO PREVENT OVERFLOW
        MarkerLayer(
          markers: bins.map((bin) {
            return Marker(
              width: 50.0, // Reduced width to prevent overflow
              height: 50.0, // Reduced height to prevent overflow
              point: bin['location'],
              child: GestureDetector(
                onTap: () => _showBinDetails(bin),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Main icon
                    Container(
                      padding: const EdgeInsets.all(6), // Reduced padding
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 4,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Icon(
                        _getStatusIcon(bin['status']),
                        color: _getStatusColor(bin['status']),
                        size: 24.0, // Reduced icon size
                      ),
                    ),
                    // ID badge - positioned absolutely to avoid column overflow
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2), // Reduced padding
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 2,
                            ),
                          ],
                        ),
                        child: Text(
                          bin['id'].replaceAll('BIN-', ''),
                          style: TextStyle(
                            fontSize: 8, // Much smaller font size
                            fontWeight: FontWeight.bold,
                            color: _getStatusColor(bin['status']),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildListView(List<Map<String, dynamic>> bins) {
    return ListView.builder(
      itemCount: bins.length,
      itemBuilder: (context, index) {
        final bin = bins[index];
        final distance = _userLocation != null 
            ? _calculateDistance(_userLocation!, bin['location']).toStringAsFixed(1)
            : 'N/A';
        
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _getStatusColor(bin['status']).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getStatusIcon(bin['status']),
                color: _getStatusColor(bin['status']),
              ),
            ),
            title: Text(
              bin['id'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(bin['address']),
                Text('Capacity: ${bin['capacity']} • ${bin['reports']} reports'),
                if (_userLocation != null)
                  Text('Distance: $distance km'),
              ],
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _showBinDetails(bin),
          ),
        );
      },
    );
  }

  Widget _buildMapControls() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton.small(
          heroTag: 'location',
          onPressed: _getUserLocation,
          backgroundColor: Colors.white,
          child: const Icon(Icons.my_location, color: Colors.blue),
        ),
        const SizedBox(height: 12),
        FloatingActionButton.small(
          heroTag: 'center',
          onPressed: () {
            _mapController.move(const LatLng(9.9252, 78.1198), 14.0);
          },
          backgroundColor: Colors.white,
          child: const Icon(Icons.center_focus_strong, color: Colors.green),
        ),
      ],
    );
  }

  void _showBinDetails(Map<String, dynamic> bin) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 60,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _getStatusColor(bin['status']).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getStatusIcon(bin['status']),
                    color: _getStatusColor(bin['status']),
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bin['id'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        bin['type'],
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
                Chip(
                  label: Text(
                    bin['status'].toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  backgroundColor: _getStatusColor(bin['status']),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildDetailRow('Address', bin['address']),
            _buildDetailRow('Capacity', bin['capacity']),
            _buildDetailRow('Last Emptied', bin['lastEmptied']),
            _buildDetailRow('User Reports', '${bin['reports']} reports'),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.directions),
                label: const Text('Navigate to Bin'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Implement navigation functionality
                },
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.check_circle),
                label: const Text('Mark as Emptied'),
                onPressed: () {
                  // Implement mark as emptied functionality
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}