
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/landing_page.dart';
import 'package:myapp/search_page.dart';
import 'package:myapp/results_page.dart';
import 'package:myapp/detail_page.dart';
import 'package:myapp/error_page.dart';

void main() {
  runApp(const MyApp());
}

final _router = GoRouter(
  errorBuilder: (context, state) => const ErrorPage(),
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LandingPage(),
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) => const SearchPage(),
    ),
    GoRoute(
      path: '/results',
      builder: (context, state) {
        try {
          return ResultsPage(data: state.extra as Map<String, dynamic>);
        } catch (e) {
          return const ErrorPage();
        }
      },
    ),
    GoRoute(
      path: '/detail',
      builder: (context, state) {
        try {
          return DetailPage(recipe: state.extra as Map<String, dynamic>);
        } catch (e) {
          return const ErrorPage();
        }
      },
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      title: 'Recipe Finder',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.deepOrange,
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
          headlineSmall: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          titleMedium: TextStyle(color: Colors.white),
        ), colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange, brightness: Brightness.dark).copyWith(surface: Colors.black),
      ),
      builder: (context, child) {
        return Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage('https://i.pinimg.com/originals/7d/4a/a5/7d4aa5687807775598a2e71162649b9c.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: child,
        );
      },
    );
  }
}
