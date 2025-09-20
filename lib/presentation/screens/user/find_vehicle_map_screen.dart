import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

class FindVehicleMapScreen extends StatefulWidget {
  const FindVehicleMapScreen({Key? key}) : super(key: key);

  @override
  _FindVehicleMapScreenState createState() => _FindVehicleMapScreenState();
}

class _FindVehicleMapScreenState extends State<FindVehicleMapScreen> {
  bool _isMapView = true;
  LatLng? _userLocation;
  String _searchQuery = '';
  String _selectedFilter = 'all';
  
  // Kuniyamuthur region coordinates (Madurai)
  final LatLng _kuniyamuthurCenter = const LatLng(9.9195, 78.1198);
  
  // Mock data for vehicle locations in Kuniyamuthur region
  final List<Map<String, dynamic>> _vehicles = [
    {
      'id': 'V001', 
      'location': const LatLng(9.9195, 78.1198), 
      'driver': 'Kumar',
      'type': 'Garbage Truck',
      'status': 'Available',
      'capacity': '80%',
      'phone': '+91 98765 43210',
      'lastUpdate': '5 mins ago'
    },
    {
      'id': 'V002', 
      'location': const LatLng(9.9252, 78.1198), 
      'driver': 'Suresh',
      'type': 'Recycling Van',
      'status': 'In Transit',
      'capacity': '60%',
      'phone': '+91 97654 32109',
      'lastUpdate': '10 mins ago'
    },
    {
      'id': 'V003', 
      'location': const LatLng(9.9310, 78.1215), 
      'driver': 'Ravi',
      'type': 'Compost Truck',
      'status': 'Available',
      'capacity': '40%',
      'phone': '+91 96543 21098',
      'lastUpdate': '2 mins ago'
    },
    {
      'id': 'V004', 
      'location': const LatLng(9.9150, 78.1150), 
      'driver': 'Mohan',
      'type': 'Garbage Truck',
      'status': 'Break',
      'capacity': '90%',
      'phone': '+91 95432 10987',
      'lastUpdate': '15 mins ago'
    },
    {
      'id': 'V005', 
      'location': const LatLng(9.9280, 78.1250), 
      'driver': 'Rajesh',
      'type': 'Recycling Van',
      'status': 'Available',
      'capacity': '30%',
      'phone': '+91 94321 09876',
      'lastUpdate': 'Just now'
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

  List<Map<String, dynamic>> get _filteredVehicles {
    List<Map<String, dynamic>> filtered = _vehicles.where((vehicle) {
      final matchesSearch = vehicle['id'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
                           vehicle['driver'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
                           vehicle['type'].toLowerCase().contains(_searchQuery.toLowerCase());
      
      final matchesFilter = _selectedFilter == 'all' || 
                           vehicle['status'].toLowerCase() == _selectedFilter.toLowerCase();
      
      return matchesSearch && matchesFilter;
    }).toList();

    // Sort by distance if user location is available
    if (_userLocation != null) {
      filtered.sort((a, b) {
        final distA = _calculateDistance(_userLocation!, a['location']);
        final distB = _calculateDistance(_userLocation!, b['location']);
        return distA.compareTo(distB);
      });
    }

    return filtered;
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'available':
        return Colors.green;
      case 'in transit':
        return Colors.blue;
      case 'break':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData _getVehicleIcon(String type) {
    switch (type.toLowerCase()) {
      case 'garbage truck':
        return Icons.local_shipping;
      case 'recycling van':
        return Icons.local_shipping;
      case 'compost truck':
        return Icons.local_shipping;
      default:
        return Icons.directions_car;
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredVehicles = _filteredVehicles;
    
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
            child: _isMapView ? _buildMapView(filteredVehicles) : _buildListView(filteredVehicles),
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
              style: const TextStyle(
                color: Colors.black
              ),
              decoration: InputDecoration(
                hintText: 'Search vehicles...',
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
              const PopupMenuItem(value: 'all', child: Text('All Vehicles')),
              const PopupMenuItem(value: 'available', child: Text('Available')),
              const PopupMenuItem(value: 'in transit', child: Text('In Transit')),
              const PopupMenuItem(value: 'break', child: Text('On Break')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMapView(List<Map<String, dynamic>> vehicles) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: _userLocation ?? _kuniyamuthurCenter,
        initialZoom: 13.0,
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
        // Vehicle Markers
        MarkerLayer(
          markers: vehicles.map((vehicle) {
            return Marker(
              width: 60.0,
              height: 60.0,
              point: vehicle['location'],
              child: GestureDetector(
                onTap: () => _showVehicleDetails(vehicle),
                child: Column(
                  children: [
                    Icon(
                      _getVehicleIcon(vehicle['type']),
                      color: _getStatusColor(vehicle['status']),
                      size: 36.0,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Text(
                        vehicle['id'],
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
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

  Widget _buildListView(List<Map<String, dynamic>> vehicles) {
    return ListView.builder(
      itemCount: vehicles.length,
      itemBuilder: (context, index) {
        final vehicle = vehicles[index];
        final distance = _userLocation != null 
            ? _calculateDistance(_userLocation!, vehicle['location']).toStringAsFixed(1)
            : 'N/A';
        
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _getStatusColor(vehicle['status']).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getVehicleIcon(vehicle['type']),
                color: _getStatusColor(vehicle['status']),
              ),
            ),
            title: Text(
              '${vehicle['type']} - ${vehicle['id']}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Driver: ${vehicle['driver']}'),
                Text('Status: ${vehicle['status']} • ${vehicle['capacity']} full'),
                if (_userLocation != null)
                  Text('Distance: $distance km • ${vehicle['lastUpdate']}'),
              ],
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => _showVehicleDetails(vehicle),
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
            // Center map on Kuniyamuthur
            // This would require a MapController in a real implementation
          },
          backgroundColor: Colors.white,
          child: const Icon(Icons.center_focus_strong, color: Colors.green),
        ),
      ],
    );
  }

  void _showVehicleDetails(Map<String, dynamic> vehicle) {
    showModalBottomSheet(
      context: context,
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
                    color: _getStatusColor(vehicle['status']).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getVehicleIcon(vehicle['type']),
                    color: _getStatusColor(vehicle['status']),
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${vehicle['type']} - ${vehicle['id']}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Driver: ${vehicle['driver']}',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildDetailRow('Status', vehicle['status'], _getStatusColor(vehicle['status'])),
            _buildDetailRow('Capacity', vehicle['capacity'], Colors.orange),
            _buildDetailRow('Phone', vehicle['phone'], Colors.blue),
            _buildDetailRow('Last Update', vehicle['lastUpdate'], Colors.grey),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.phone),
                label: const Text('Call Driver'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Implement call functionality
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          Text(
            value,
            style: TextStyle(color: color, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}