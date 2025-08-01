import 'package:flutter/material.dart';
import '../presentation/ai_recommendations/ai_recommendations.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String aiRecommendations = '/ai-recommendations';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const AiRecommendations(),
    aiRecommendations: (context) => const AiRecommendations(),
    // TODO: Add your other routes here
  };
}
