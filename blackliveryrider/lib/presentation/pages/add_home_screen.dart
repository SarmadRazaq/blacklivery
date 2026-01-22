import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/data/mock_data.dart';

class AddHomeScreen extends StatefulWidget {
  const AddHomeScreen({super.key});

  @override
  State<AddHomeScreen> createState() => _AddHomeScreenState();
}

class _AddHomeScreenState extends State<AddHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  // Mock search results
  final List<_PlaceSearchResult> _searchResults = [
    _PlaceSearchResult(
      name: 'Prime Right Estate',
      address: 'Edit 3456 Soja Street, Mitchell, SD 57301',
    ),
  ];

  List<_PlaceSearchResult> get _filteredResults {
    if (_searchQuery.isEmpty) {
      return _searchResults;
    }
    return _searchResults.where((result) {
      return result.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          result.address.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  void _selectPlace(_PlaceSearchResult result) {
    final savedPlace = SavedPlace(
      id: 'home',
      name: 'Home',
      address: result.address,
      type: 'home',
    );
    Navigator.pop(context, savedPlace);
  }

  void _useCurrentLocation() {
    final savedPlace = SavedPlace(
      id: 'home',
      name: 'Home',
      address: 'Current Location',
      type: 'home',
    );
    Navigator.pop(context, savedPlace);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPri,
      appBar: AppBar(
        backgroundColor: AppColors.bgPri,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.inputBg,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.inputBorder),
            ),
            child: const Icon(
              Icons.chevron_left,
              color: Colors.white,
            ),
          ),
        ),
        title: Text(
          'Add Home',
          style: AppTextStyles.heading3.copyWith(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.inputBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.inputBorder),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  Icon(
                    Icons.home_outlined,
                    color: AppColors.yellow90,
                    size: 22,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      style: AppTextStyles.body.copyWith(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search an address',
                        hintStyle: AppTextStyles.body.copyWith(
                          color: AppColors.txtInactive,
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search results
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _filteredResults.length + 1, // +1 for current location
              itemBuilder: (context, index) {
                if (index == _filteredResults.length) {
                  return _buildCurrentLocationItem();
                }
                final result = _filteredResults[index];
                return _buildSearchResultItem(result);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResultItem(_PlaceSearchResult result) {
    return GestureDetector(
      onTap: () => _selectPlace(result),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.inputBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.inputBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.bgPri,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.location_on_outlined,
                color: AppColors.yellow90,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    result.name,
                    style: AppTextStyles.body.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    result.address,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.txtInactive,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentLocationItem() {
    return GestureDetector(
      onTap: _useCurrentLocation,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8, top: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              Icons.my_location,
              color: AppColors.yellow90,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              'Use My Current Location',
              style: AppTextStyles.body.copyWith(
                color: AppColors.yellow90,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceSearchResult {
  final String name;
  final String address;

  _PlaceSearchResult({
    required this.name,
    required this.address,
  });
}
