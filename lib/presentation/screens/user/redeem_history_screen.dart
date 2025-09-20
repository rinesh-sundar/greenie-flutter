import 'package:flutter/material.dart';

class RedeemHistoryScreen extends StatefulWidget {
  const RedeemHistoryScreen({Key? key}) : super(key: key);

  @override
  _RedeemHistoryScreenState createState() => _RedeemHistoryScreenState();
}

class _RedeemHistoryScreenState extends State<RedeemHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentPoints = 1250; // Mock points balance

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Redeem & History'),
        backgroundColor: isDarkMode ? Colors.green.shade900 : Colors.white,
        elevation: 1,
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.green.shade800,
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.green,
          labelColor: Colors.green,
          unselectedLabelColor: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
          tabs: const [
            Tab(icon: Icon(Icons.store), text: 'Redeem'),
            Tab(icon: Icon(Icons.history), text: 'History'),
          ],
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: isDarkMode 
            ? LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.green.shade900.withOpacity(0.3),
                  Colors.green.shade800.withOpacity(0.1),
                  Colors.transparent,
                ],
              )
            : LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.green.shade50,
                  Colors.green.shade100.withOpacity(0.3),
                  Colors.transparent,
                ],
              ),
        ),
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildRedeemTab(context),
            _buildHistoryTab(context),
          ],
        ),
      ),
    );
  }

  Widget _buildRedeemTab(BuildContext context) {
    final theme = Theme.of(context);
    
    // Mock store items
    final List<Map<String, dynamic>> storeItems = [
      {
        'name': 'Reusable Bag', 
        'points': 50, 
        'icon': Icons.shopping_bag,
        'color': Colors.blue,
        'description': 'Eco-friendly cotton bag'
      },
      {
        'name': 'Plant Sapling', 
        'points': 100, 
        'icon': Icons.local_florist,
        'color': Colors.green,
        'description': 'Grow your own tree'
      },
      {
        'name': 'Discount Coupon', 
        'points': 150, 
        'icon': Icons.local_offer,
        'color': Colors.orange,
        'description': '20% off eco products'
      },
      {
        'name': 'Eco-friendly Bottle', 
        'points': 200, 
        'icon': Icons.local_drink,
        'color': Colors.purple,
        'description': 'Stainless steel bottle'
      },
      {
        'name': 'Solar Charger', 
        'points': 300, 
        'icon': Icons.solar_power,
        'color': Colors.amber,
        'description': 'Portable solar charger'
      },
      {
        'name': 'Compost Kit', 
        'points': 250, 
        'icon': Icons.eco,
        'color': Colors.brown,
        'description': 'Home composting system'
      },
    ];

    return Column(
      children: [
        // Points Balance Card
        _buildPointsBalanceCard(context),
        const SizedBox(height: 16),
        
        // Store Items Grid
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
            ),
            itemCount: storeItems.length,
            itemBuilder: (context, index) {
              final item = storeItems[index];
              final canAfford = _currentPoints >= item['points'];
              
              return _buildStoreItem(context, item, canAfford);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPointsBalanceCard(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.star, color: Colors.amber, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Available Points',
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$_currentPoints',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoreItem(BuildContext context, Map<String, dynamic> item, bool canAfford) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: canAfford ? () => _redeemItem(context, item) : null,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: canAfford ? null : Colors.grey.shade100.withOpacity(0.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Item Icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: item['color'].withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(item['icon'], size: 32, color: item['color']),
              ),
              const SizedBox(height: 12),
              
              // Item Name
              Text(
                item['name'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              
              // Item Description
              Text(
                item['description'],
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              
              // Points Required
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: canAfford ? Colors.green.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${item['points']} Points',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: canAfford ? Colors.green : Colors.grey,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              
              // Redeem Button or Not Enough Points
              if (!canAfford)
                Text(
                  'Need ${item['points'] - _currentPoints} more',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.red,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _redeemItem(BuildContext context, Map<String, dynamic> item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Redeem ${item['name']}?'),
        content: Text('This will cost ${item['points']} points. Confirm redemption?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentPoints -= (item['points'] as int);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${item['name']} redeemed successfully!'),
                  backgroundColor: Colors.green.shade700,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text('Confirm', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryTab(BuildContext context) {
    // Mock history data
    final List<Map<String, dynamic>> history = [
      {
        'title': 'Reusable Bag Redeemed',
        'points': 50,
        'date': '18 Sep, 2025',
        'status': 'Delivered',
        'icon': Icons.shopping_bag,
        'color': Colors.green,
      },
      {
        'title': 'Plant Sapling Redeemed',
        'points': 100,
        'date': '15 Sep, 2025',
        'status': 'Shipped',
        'icon': Icons.local_florist,
        'color': Colors.blue,
      },
      {
        'title': 'Discount Coupon Redeemed',
        'points': 150,
        'date': '12 Sep, 2025',
        'status': 'Processing',
        'icon': Icons.local_offer,
        'color': Colors.orange,
      },
      {
        'title': 'Eco-friendly Bottle Redeemed',
        'points': 200,
        'date': '10 Sep, 2025',
        'status': 'Delivered',
        'icon': Icons.local_drink,
        'color': Colors.purple,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: history.length,
      itemBuilder: (context, index) {
        final item = history[index];
        return _buildHistoryItem(context, item, index == history.length - 1);
      },
    );
  }

  Widget _buildHistoryItem(BuildContext context, Map<String, dynamic> item, bool isLast) {
    IconData statusIcon;
    Color statusColor;
    
    switch (item['status']) {
      case 'Delivered':
        statusIcon = Icons.check_circle;
        statusColor = Colors.green;
        break;
      case 'Shipped':
        statusIcon = Icons.local_shipping;
        statusColor = Colors.blue;
        break;
      case 'Processing':
        statusIcon = Icons.access_time;
        statusColor = Colors.orange;
        break;
      default:
        statusIcon = Icons.info;
        statusColor = Colors.grey;
    }

    return Card(
      elevation: 2,
      margin: EdgeInsets.only(bottom: isLast ? 0 : 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: item['color'].withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(item['icon'], color: item['color']),
        ),
        title: Text(item['title']),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(item['date']),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(statusIcon, size: 16, color: statusColor),
                const SizedBox(width: 4),
                Text(
                  item['status'],
                  style: TextStyle(color: statusColor),
                ),
              ],
            ),
          ],
        ),
        trailing: Text(
          '-${item['points']}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
      ),
    );
  }
}