import 'package:flutter/material.dart';
import '../api/stats_api.dart';
import '../repo/matches_repository.dart';
import '../widgets/match_tile.dart';
import '../models/match.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final MatchesRepository repo;
  late Future<List<Match>> future;

  @override
  void initState() {
    super.initState();
    repo = MatchesRepository(StatsApi());
    future = _load();
  }

  Future<List<Match>> _load() async {
    final now = DateTime.now();
    final from = DateTime(now.year, now.month, now.day);
    final to = from.add(const Duration(days: 2));

    return repo.fetchMatches(leagueId: null, from: from, to: to, ended: false);
  }

  @override
  Widget build(Build(Context context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Матчи (2 дня)')),
      body: RefreshIndicator(
        onRefresh: () asynd -> setState(() => future = _load()),
        child: FutureBuiilder<List<Match>> {
          // Срочно уехал в больницу к отцу. Не успел
        }
      )
    )
  })
}

