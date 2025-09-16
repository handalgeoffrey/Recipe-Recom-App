# Recipe Finder App Blueprint

## Overview

This document outlines the plan, architecture, and features of the Recipe Finder application. The goal is to create a minimal, modern, and user-friendly Flutter app that recommends recipes based on user-provided ingredients, powered by a Python backend.

## Architecture

The application will follow a layered, feature-first architecture:

-   **Presentation Layer (UI):** Built with Flutter, organized by features. It includes pages, widgets, and state management (`provider`).
-   **Backend Layer:** A Python server using the Flask framework will handle API requests.
-   **Navigation:** `go_router` will be used for declarative routing.
-   **Styling:** Material 3 theming with `ColorScheme.fromSeed` and custom fonts via `google_fonts`.

## Current Plan: Fixes and Enhancements

1.  **Fix Backend Environment:** Add Python to `.idx/dev.nix` so the Flask server can run.
2.  **Add Dependencies:** Add `flutter_animate` and `lottie` for UI animations.
3.  **Enhance Landing Page:**
    *   Add a gradient background.
    *   Animate the title and button with a fade-in effect.
4.  **Enhance Search Page:**
    *   Style the search bar.
    *   Add a `Lottie` animation for the loading state.
5.  **Enhance Results Page:**
    *   Switch to a `GridView` layout.
    *   Animate cards with a slide-up and fade-in effect.
    *   Implement pull-to-refresh.
    *   Enable navigation to a new `DetailPage`.
6.  **Create Detail Page:**
    *   Build a details screen that shows a larger image and more info.
    *   Use a `Hero` animation for the image transition from the results page.
7.  **Refine Backend:**
    *   Implement proper error handling for API failures or no results.
    *   Integrate a real recipe API like Spoonacular (using a placeholder for the API key).
