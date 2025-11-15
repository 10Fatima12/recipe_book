import 'package:flutter/material.dart';
import '../models/recipe_model.dart';
import '../utils/constants.dart';
import '../utils/responsive_helper.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/recipe_card.dart';
import 'recipe_details_screen.dart';

class SearchScreen extends StatefulWidget {
  final List<Recipe> recipes;

  const SearchScreen({super.key, required this.recipes});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Recipe> _searchResults = [];
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
        _isSearching = false;
      });
      return;
    }

    setState(() {
      _isSearching = true;
      _searchResults = widget.recipes.where((recipe) {
        final nameLower = recipe.name.toLowerCase();
        final descriptionLower = recipe.description.toLowerCase();
        final categoryLower = recipe.category.toLowerCase();
        final queryLower = query.toLowerCase();

        // Search in ingredients
        final ingredientsMatch = recipe.ingredients.any(
              (ingredient) => ingredient.toLowerCase().contains(queryLower),
        );

        return nameLower.contains(queryLower) ||
            descriptionLower.contains(queryLower) ||
            categoryLower.contains(queryLower) ||
            ingredientsMatch;
      }).toList();
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchResults = [];
      _isSearching = false;
    });
  }

  void _navigateToDetails(Recipe recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecipeDetailsScreen(recipe: recipe),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.getHorizontalPadding(context);
    final crossAxisCount = ResponsiveHelper.getCrossAxisCount(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Search Recipes',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: EdgeInsets.all(horizontalPadding),
            color: AppColors.white,
            child: Column(
              children: [
                CustomSearchBar(
                  controller: _searchController,
                  onChanged: _performSearch,
                  onClear: _clearSearch,
                  hintText: 'Search by name, category, or ingredient...',
                ),
                const SizedBox(height: 8),
                Text(
                  _isSearching
                      ? '${_searchResults.length} recipe${_searchResults.length != 1 ? 's' : ''} found'
                      : 'Start typing to search...',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textLight,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Results
          Expanded(
            child: _buildSearchResults(horizontalPadding, crossAxisCount),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults(double horizontalPadding, int crossAxisCount) {
    if (!_isSearching) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search,
              size: 80,
              color: AppColors.textLight.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'Search for your favorite recipes',
              style: TextStyle(
                fontSize: 18,
                color: AppColors.textLight,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding * 2),
              child: Text(
                'Try searching by recipe name, category, or ingredients',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textLight.withOpacity(0.7),
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 80,
              color: AppColors.textLight.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No recipes found',
              style: TextStyle(
                fontSize: 18,
                color: AppColors.textLight,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try different keywords',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textLight.withOpacity(0.7),
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: EdgeInsets.all(horizontalPadding),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final recipe = _searchResults[index];
        return RecipeCard(
          recipe: recipe,
          onTap: () => _navigateToDetails(recipe),
        );
      },
    );
  }
}