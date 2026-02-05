import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/league_filter_screen.dart';
void main() {
  runApp(const StatsApp());
}

class StatsApp extends StatelessWidget {
  const StatsApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stats Matches',
      theme: ThemeData(useMaterial3: true),
      home: const RootTabs(),
    );
  }
}

class RootTabs extends StatefulWidget {
  const RootTabs({super.key});

  @override
  State<RootTabs> createState() => _RootTabsState();
}

class _RootTabsState extends State<RootTabs> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      const HomeScreen(),
      const LeagueFilterScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: screens[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icon.sports_soccer), label: 'Ближайшие'),
          NavigationDestination(icon: Icon(Icon.filter.alt), label: 'Фильтр'),
        ],
      ),
    );
  }
}