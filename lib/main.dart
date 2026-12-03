import 'package:flutter/material.dart';

import 'controllers/app_controller.dart';
import 'navigation/main_navigation.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyTripApp());
}

/// Root widget for the MyTrip application.
class MyTripApp extends StatefulWidget {
  const MyTripApp({super.key, this.controller});

  final AppController? controller;

  @override
  State<MyTripApp> createState() => _MyTripAppState();
}

class _MyTripAppState extends State<MyTripApp> {
  late final AppController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? AppController();
    if (_controller.destinations.isEmpty && !_controller.isLoading) {
      _controller.loadInitialData();
    }
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyTrip',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: MainNavigation(controller: _controller),
    );
  }
}
