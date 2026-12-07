import 'package:flutter/material.dart';
import 'package:techev/app/app_shell.dart';
import 'package:techev/app/di.dart';
import 'package:techev/core/theme/app_theme.dart';

class TechEvApp extends StatefulWidget {
  const TechEvApp({super.key, this.dependencies});

  final AppDependencies? dependencies;

  @override
  State<TechEvApp> createState() => _TechEvAppState();
}

class _TechEvAppState extends State<TechEvApp> {
  late final AppDependencies _deps;
  late final bool _ownsDeps;
  ThemeMode _themeMode = ThemeMode.light;

  @override
  void initState() {
    super.initState();
    _ownsDeps = widget.dependencies == null;
    _deps = widget.dependencies ?? AppDependencies.create();
  }

  @override
  void dispose() {
    if (_ownsDeps) {
      _deps.dispose();
    }
    super.dispose();
  }

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechEv',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: AppShell(
        deps: _deps,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
