import 'package:flutter/material.dart';

class BinInformationScreen extends StatelessWidget {
  const BinInformationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bin Information'),
        backgroundColor: isDarkMode ? Colors.green.shade900 : Colors.white,
        elevation: 1,
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.green.shade800,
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
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            const SizedBox(height: 8),
            // Header
            _buildHeader(context),
            const SizedBox(height: 24),
            // Info Cards
            _buildInfoCard(
              context,
              title: 'Organic Waste',
              icon: Icons.eco,
              color: Colors.green,
              description: 'Includes kitchen waste like vegetable peels, fruit scraps, and leftover food. This waste is biodegradable and can be composted.',
              examples: ['Fruit scraps', 'Vegetable peels', 'Coffee grounds', 'Eggshells'],
              doList: ['Compost at home', 'Use biodegradable bags'],
              dontList: ['Mix with plastics', 'Include meat products'],
            ),
            const SizedBox(height: 20),
            _buildInfoCard(
              context,
              title: 'Recyclable Waste',
              icon: Icons.recycling,
              color: Colors.blue,
              description: 'Includes paper, cardboard, plastic bottles, glass containers, and metal cans. These items can be processed and reused.',
              examples: ['Paper & cardboard', 'Plastic bottles', 'Glass containers', 'Metal cans'],
              doList: ['Rinse containers', 'Flatten cardboard'],
              dontList: ['Include food residue', 'Mix with garbage'],
            ),
            const SizedBox(height: 20),
            _buildInfoCard(
              context,
              title: 'Hazardous Waste',
              icon: Icons.warning_amber,
              color: Colors.orange,
              description: 'Includes batteries, paint cans, light bulbs, and electronics. These items require special disposal to prevent environmental harm.',
              examples: ['Batteries', 'Electronics', 'Paint cans', 'Light bulbs'],
              doList: ['Take to collection centers', 'Store separately'],
              dontList: ['Dispose in regular trash', 'Burn or incinerate'],
            ),
            const SizedBox(height: 24),
            // Additional Resources
            _buildResourcesSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Waste Sorting Guide',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Learn how to properly sort your waste for efficient recycling and disposal',
          style: TextStyle(
            fontSize: 16,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required String description,
    required List<String> examples,
    required List<String> doList,
    required List<String> dontList,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with icon
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 20, 
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Description
            Text(
              description,
              style: TextStyle(
                fontSize: 16, 
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            // Examples
            _buildListSection(
              context,
              title: 'Examples:',
              items: examples,
              icon: Icons.check_circle_outline,
              color: Colors.green,
            ),
            const SizedBox(height: 16),
            // Do's and Don'ts in a row
            Row(
              children: [
                Expanded(
                  child: _buildListSection(
                    context,
                    title: 'Do:',
                    items: doList,
                    icon: Icons.check,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildListSection(
                    context,
                    title: 'Don\'t:',
                    items: dontList,
                    icon: Icons.close,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListSection(
    BuildContext context, {
    required String title,
    required List<String> items,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  item,
                  style: TextStyle(
                    fontSize: 14,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
                  ),
                ),
              ),
            ],
          ),
        )).toList(),
      ],
    );
  }

  Widget _buildResourcesSection(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.help_outline, color: Colors.blue, size: 24),
                ),
                const SizedBox(width: 12),
                Text(
                  'Need More Help?',
                  style: TextStyle(
                    fontSize: 18, 
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildResourceItem(
              context,
              title: 'Recycling Guidelines PDF',
              subtitle: 'Download detailed recycling instructions',
              icon: Icons.description,
              color: Colors.blue,
            ),
            const Divider(height: 24),
            _buildResourceItem(
              context,
              title: 'Collection Schedule',
              subtitle: 'View pickup days for your area',
              icon: Icons.calendar_today,
              color: Colors.green,
            ),
            const Divider(height: 24),
            _buildResourceItem(
              context,
              title: 'Contact Support',
              subtitle: 'Get help with waste disposal questions',
              icon: Icons.support_agent,
              color: Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResourceItem(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return InkWell(
      onTap: () {
        // Handle resource item tap
      },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}