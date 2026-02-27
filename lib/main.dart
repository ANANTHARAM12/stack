import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/analysis_provider.dart';
import 'screens/auth_screen.dart';
import 'screens/dashboard_screen.dart';
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProxyProvider<AuthProvider, AnalysisProvider>(
          create: (_) => AnalysisProvider(null),
          update: (_, auth, previous) => (previous ?? AnalysisProvider(auth))..update(auth),
        ),
      ],
      child: const YouTubeSentimentApp(),
    ),
  );
}

class YouTubeSentimentApp extends StatelessWidget {
  const YouTubeSentimentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'YouTube Sentiment Analyzer',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Roboto',
      ),
      home: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          if (auth.isAuthenticated) {
            return DashboardScreen();
          } else {
            return const AuthScreen();
          }
        },
      ),
    );
  }
}
