import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:greenie/presentation/widgets/custom_button.dart';

class PointsScreen extends StatefulWidget {
  const PointsScreen({Key? key}) : super(key: key);

  @override
  _PointsScreenState createState() => _PointsScreenState();
}

class _PointsScreenState extends State<PointsScreen> {
  final List<Map<String, dynamic>> _trashCategories = [
    {
      'name': 'Organic',
      'icon': Icons.eco,
      'color': Colors.green,
      'points': 10,
      'description': 'Food waste, yard trimmings, compostable materials'
    },
    {
      'name': 'Recyclable',
      'icon': Icons.recycling,
      'color': Colors.blue,
      'points': 15,
      'description': 'Paper, plastic, glass, metal containers'
    },
    {
      'name': 'Hazardous',
      'icon': Icons.warning,
      'color': Colors.orange,
      'points': 20,
      'description': 'Batteries, electronics, chemicals, medications'
    },
  ];

  Map<String, dynamic>? _selectedCategory;
  File? _image;
  final ImagePicker _picker = ImagePicker();
  bool _isSubmitting = false;

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      maxWidth: 1000,
    );

    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      }
    });
  }

  void _removeImage() {
    setState(() {
      _image = null;
    });
  }

  void _submit() async {
    if (_selectedCategory == null || _image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please select a category and upload an image.'),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock submission logic
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Submission successful! +${_selectedCategory!['points']} points awarded.'),
        backgroundColor: Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        duration: const Duration(seconds: 3),
      ),
    );

    setState(() {
      _image = null;
      _selectedCategory = null;
      _isSubmitting = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Earn Points'),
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
          padding: const EdgeInsets.all(20.0),
          children: [
            // Points Summary
            _buildPointsSummary(context),
            const SizedBox(height: 24),

            // Instructions
            _buildInstructionsCard(context),
            const SizedBox(height: 24),

            // Category Selection
            _buildCategorySection(context),
            const SizedBox(height: 24),

            // Image Upload
            _buildImageUploadSection(context),
            const SizedBox(height: 32),

            // Submit Button
            _buildSubmitButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildPointsSummary(BuildContext context) {
    return Card(
      elevation: 4,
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
                    'Current Points',
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '1,250', // Mock points value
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

  Widget _buildInstructionsCard(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const Icon(Icons.info_outline, color: Colors.blue, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Upload a clear photo of your properly sorted trash to earn points',
                style: TextStyle(
                  fontSize: 14,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Trash Category',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _trashCategories.map((category) {
            final bool isSelected = _selectedCategory == category;
            return _buildCategoryCard(context, category, isSelected);
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(BuildContext context, Map<String, dynamic> category, bool isSelected) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedCategory = isSelected ? null : category;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected 
            ? category['color'].withOpacity(0.1)
            : Theme.of(context).cardTheme.color,
          border: Border.all(
            color: isSelected ? category['color'] : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              category['icon'],
              size: 32,
              color: isSelected ? category['color'] : Colors.grey.shade600,
            ),
            const SizedBox(height: 8),
            Text(
              category['name'],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? category['color'] : Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '+${category['points']} pts',
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? category['color'] : Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageUploadSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload Photo',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: _pickImage,
          child: Container(
            height: 200,
            decoration: BoxDecoration(
              color: _image != null ? Colors.transparent : Colors.grey.shade100,
              border: Border.all(
                color: _image != null ? Colors.transparent : Colors.grey.shade300,
                width: 2,
                style: _image != null ? BorderStyle.none : BorderStyle.solid,
              ),
              borderRadius: BorderRadius.circular(16),
              image: _image != null 
                ? DecorationImage(
                    image: FileImage(_image!),
                    fit: BoxFit.cover,
                  )
                : null,
            ),
            child: _image != null
                ? Stack(
                    children: [
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.close, size: 20, color: Colors.white),
                            onPressed: _removeImage,
                          ),
                        ),
                      ),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.camera_alt,
                        size: 48,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Tap to take a picture',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Make sure the trash is clearly visible',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    return Column(
      children: [
        if (_selectedCategory != null && _image != null) ...[
          Text(
            'You will earn: +${_selectedCategory!['points']} points',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 16),
        ],
        CustomButton(
          onPressed: _isSubmitting ? () {} : _submit,
          text: _isSubmitting ? 'Processing...' : 'Submit for Points',
          isLoading: _isSubmitting,
        ),
      ],
    );
  }
}