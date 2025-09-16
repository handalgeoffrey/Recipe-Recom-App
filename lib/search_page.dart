
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _controller = TextEditingController();
  bool _isLoading = false;
  String? _error;

  Future<void> _getRecipes() async {
    if (_controller.text.isEmpty) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=${_controller.text}'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['meals'] == null) {
          setState(() {
            _error = 'No recipes found for "${_controller.text}". Try another ingredient!';
          });
        } else {
          // ignore: use_build_context_synchronously
          context.go('/results', extra: data);
        }
      } else {
        setState(() {
          _error = 'Failed to fetch recipes. Please try again later.';
        });
      }
    } catch (e) {
      setState(() {
        _error = 'An error occurred. Please check your connection.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('Search for Recipes', style: GoogleFonts.playfairDisplay(fontSize: 22)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: SizedBox(
            height: screenHeight * 0.7,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'What are you craving?',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ).animate().fadeIn(duration: 600.ms),
                const SizedBox(height: 50),
                _buildSearchField(),
                const SizedBox(height: 50),
                if (_isLoading)
                  Lottie.network(
                    'https://lottie.host/c9f4d9cf-2b7a-4b7b-91ff-9a5c66bb1c33/l6Q3b1Y2aA.json',
                    width: 180,
                    height: 180,
                  )
                else
                  _buildSearchButton(),
                if (_error != null && !_isLoading)
                  Padding(
                    padding: const EdgeInsets.only(top: 30.0),
                    child: Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.lato(color: Colors.redAccent.shade100, fontSize: 17, fontWeight: FontWeight.w600),
                    ).animate().shake(hz: 5, duration: 400.ms),
                  ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: TextField(
          controller: _controller,
          style: GoogleFonts.lato(color: Colors.white, fontSize: 18),
          decoration: InputDecoration(
            hintText: 'e.g., chicken, pasta, beef',
            hintStyle: GoogleFonts.lato(color: Colors.white60, fontSize: 18),
            filled: true,
            fillColor: Colors.white.withOpacity(0.15),
            border: InputBorder.none,
            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 20, right: 12),
              child: Icon(Icons.search, color: Colors.white, size: 26),
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 22),
          ),
          onSubmitted: (_) => _getRecipes(),
        ),
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 600.ms);
  }

  Widget _buildSearchButton() {
    return ElevatedButton.icon(
      onPressed: _getRecipes,
      icon: const Icon(Icons.restaurant_menu, size: 24),
      label: Text(
        'Find Recipes',
        style: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepOrange.withOpacity(0.9),
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 22),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        elevation: 12,
        shadowColor: Colors.deepOrange.withOpacity(0.7),
      ),
    ).animate().slideY(begin: 0.3, duration: 500.ms).scaleXY(begin: 0.8).shimmer(delay: 800.ms, duration: 1200.ms);
  }
}
