import 'package:flutter/material.dart';
import 'package:techev/app/di.dart';
import 'package:techev/core/theme/app_theme.dart';
import 'package:techev/core/theme/tokens.dart';
import 'package:techev/features/dev/presentation/ui_gallery_screen.dart';
import 'package:techev/features/events/presentation/pages/discover_page.dart';
import 'package:techev/features/saved/presentation/pages/saved_events_page.dart';

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.deps,
    required this.onToggleTheme,
  });

  final AppDependencies deps;
  final VoidCallback onToggleTheme;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final pages = <Widget>[
      DiscoverPage(
        discoverController: widget.deps.discoverController,
        savedController: widget.deps.savedController,
        onToggleTheme: widget.onToggleTheme,
        onOpenGallery: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => UiGalleryScreen(onToggleTheme: widget.onToggleTheme),
            ),
          );
        },
      ),
      SavedEventsPage(
        getEvents: widget.deps.getEvents,
        savedController: widget.deps.savedController,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: colors.borderSubtle,
              width: AppSizes.borderWidth,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) =>
              setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore_rounded),
              label: 'Discover',
            ),
            NavigationDestination(
              icon: Icon(Icons.bookmark_border_rounded),
              selectedIcon: Icon(Icons.bookmark_rounded),
              label: 'Saved',
            ),
          ],
        ),
      ),
    );
  }
}
