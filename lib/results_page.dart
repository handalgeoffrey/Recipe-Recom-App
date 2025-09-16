
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ResultsPage extends StatelessWidget {
  final Map<String, dynamic> data;

  const ResultsPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final meals = data['meals'] as List?;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('Found Recipes', style: GoogleFonts.playfairDisplay(fontSize: 22)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: meals == null
          ? _buildNoResults()
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final recipe = meals[index];
                return _buildRecipeCard(context, recipe, index);
              },
            ),
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.restaurant_menu, size: 120, color: Colors.white54),
          const SizedBox(height: 24),
          Text(
            'No Recipes Found',
            style: GoogleFonts.playfairDisplay(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(
            'Try searching for a different ingredient.',
            textAlign: TextAlign.center,
            style: GoogleFonts.lato(fontSize: 18, color: Colors.white70),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms);
  }

  Widget _buildRecipeCard(BuildContext context, Map<String, dynamic> recipe, int index) {
    return GestureDetector(
      onTap: () => context.go('/detail', extra: recipe),
      child: Hero(
        tag: recipe['strMealThumb']!,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildBackgroundImage(recipe['strMealThumb']!),
              _buildGlassmorphismLayer(),
              _buildCardContent(context, recipe['strMeal']!),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(delay: (100 * index).ms, duration: 500.ms).slideY(begin: 0.3);
  }

  Widget _buildBackgroundImage(String imageUrl) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(color: Colors.black38),
      errorWidget: (context, url, error) => Container(
        color: Colors.black38,
        child: const Icon(Icons.error, color: Colors.redAccent),
      ),
    );
  }

  Widget _buildGlassmorphismLayer() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
          stops: const [0.5, 1.0],
        ),
      ),
    );
  }

  Widget _buildCardContent(BuildContext context, String title) {
    return Align(
      alignment: Alignment.bottomLeft,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.playfairDisplay(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [const Shadow(blurRadius: 8, color: Colors.black)],
          ),
        ),
      ),
    );
  }
}
