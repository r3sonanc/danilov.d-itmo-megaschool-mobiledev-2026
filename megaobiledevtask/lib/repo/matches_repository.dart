import '../api/stats_api.dart';
import '../models/match.dart';
import '../models/league.dart';

class MatchesRepository {
  final StatsApi api;

  MatchesRepository(this.api);

  Future<List<Match>> fetchMatches({
    required int? leagueId,
    required DateTime from,
    required DateTime to,
    required bool ended,
  }) async {
    final fromStr = _ymd(from);
    final toStr = _ymd(to);

    final query = <String, dynamic>{
      'from': fromStr,
      'to': toStr,
      'order': ended ? -1 : 1,
      'limit': 2000,
    }; 

    if (leagueId != null) query['leagueid'] = leagueId;

    query['Ended'] = ended;
    
    final data = await api.get('/games/list', query);

    final List list = _extractList(data);

    final matches = list 
        .whereType<Map>()
        .map((e) => Match.fromJson(Map<String, dynamic>.from(e)))
        .toList();

        final filtered = matches.where((m) => ended ? m.status == 'finished' : m.status == 'scheduled').toList();

        filtered.sort((a, b) => ended
            ? b.startTime.compareTo(a.startTime)
            : a.startTime.compareTo(b.startTime));

        return filtered;
  }
        
  Future<List<League>> fetchLeagues() async {
   // попытка:
    try {
      final data = await api.get('/leagues/list', {'limit': 5000});
      final list = _extractList(data);
      final leagues = list
          .whereType<Map>()
          .map((e) => League.fromJson(Map<String, dynamic>.from(e)))
          .where((l) => l.id != 0 && l.name.isNotEmpty)
          .toList();

      leagues.sort((a, b) => a.toString().compareTo(b.toString()));
      if (leagues.isNotEmpty) return leagues;
    } catch (_) {}
    return [
      League(id: 39, name: 'Premier League', country: 'England'),
      League(id: 2, name: 'Champions League', country: 'UEFA'),
      League(id: 140, name: 'La Liga', country: 'Spain'),
    ];
  }

  String _ymd(DateTime d) {
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '$y-$m-$day';
  }

  List _extraxctList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      final m = Map<String, dynamic>.from(data as Map);
      final candidates = ['data', 'Data', 'games', 'Games', 'result', 'Result'];
      for (final k in candidates) {
        if (m[k] is List) return m[k] as List;
      }
    }
    return const[];
  }   
}