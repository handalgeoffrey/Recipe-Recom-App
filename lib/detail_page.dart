
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> recipe;

  const DetailPage({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final ingredients = _getIngredients(recipe);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Ingredients'),
                  const SizedBox(height: 20),
                  _buildIngredientsList(ingredients),
                  const SizedBox(height: 40),
                  _buildSectionTitle('Instructions'),
                  const SizedBox(height: 20),
                  _buildInstructions(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      backgroundColor: Colors.black.withOpacity(0.7),
      elevation: 0,
      stretch: true,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.symmetric(horizontal: 60, vertical: 16),
        centerTitle: true,
        title: Text(
          recipe['strMeal']!,
          textAlign: TextAlign.center,
          style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        background: Hero(
          tag: recipe['strMealThumb']!,
          child: CachedNetworkImage(
            imageUrl: recipe['strMealThumb']!,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(color: Colors.black38),
            errorWidget: (context, url, error) => const Icon(Icons.error, color: Colors.redAccent),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.playfairDisplay(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
    ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.1);
  }

  Widget _buildIngredientsList(List<String> ingredients) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(width: 1.5, color: Colors.white.withOpacity(0.2)),
          ),
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            children: ingredients.map((ingredient) {
              return Chip(
                label: Text(ingredient, style: GoogleFonts.lato(color: Colors.white, fontWeight: FontWeight.w500)),
                backgroundColor: Colors.deepOrange.withOpacity(0.6),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: Colors.deepOrange.withOpacity(0.8), width: 1),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 600.ms);
  }

  Widget _buildInstructions() {
    return Text(
      recipe['strInstructions'] ?? 'No instructions provided.',
      style: GoogleFonts.lato(fontSize: 17, color: Colors.white.withOpacity(0.9), height: 1.7),
    ).animate().fadeIn(delay: 400.ms, duration: 600.ms);
  }

  List<String> _getIngredients(Map<String, dynamic> recipe) {
    final ingredients = <String>[];
    for (int i = 1; i <= 20; i++) {
      final ingredient = recipe['strIngredient$i'];
      final measure = recipe['strMeasure$i'];
      if (ingredient != null && ingredient.isNotEmpty) {
        ingredients.add('$measure $ingredient'.trim());
      } else {
        break;
      }
    }
    return ingredients;
  }
}
