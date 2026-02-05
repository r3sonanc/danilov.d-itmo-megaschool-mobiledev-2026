class Match {
  final int id;
  final DateTime startTime;
  final String home;
  final String away;
  final String leagueName;
  final String countryName;
  final String status; 

  Match({
    required this.id,
    required this.startTime,
    required this.home,
    required this.away,
    required this.leagueName,
    required this.countryName,
    required this.status,
  });

  factory Match.fromJson(Map<String, dynamic> j) {
    final id = (j['Id'] ?? j['id'] ?? j['GameId'] ?? j['game_id'] ?? 0) as int;

    final rawTime = j['StartTime'] ?? j['start_time'] ?? j['DateTime'] ?? j['date'];
    DateTime start;
    if (rawTime is String) {
      start = DateTime.tryParse(rawTime) ?? DateTime.fromMillisecondsSinceEpoch(0);
    } else if (rawTime is int) {
      start = rawTime > 200000000000
          ? DateTime.fromMicrosecondsSinceEpoch(rawTime)
          : DateTime.fromMicrosecondsSinceEpoch(rawTime * 1000);
    } else {
      start = DateTime.fromMicrosecondsSinceEpoch(0);
    }

    String pickStr(dynamic v) => (v == null) ? '' : v.toString();

    final home = pickStr(j['HomeTeam'] ?? j['home'] ?? j['HomeName'] ?? j['home_team']);
    final away = pickStr(j['AwayTeam'] ?? j['away'] ?? j['AwayName'] ?? j['away_home']);

    final legueName = pickStr(j['LeagueName'] ?? j['league']?j['name'] ?? j['league_team']);
    final countryName = pickStr(j['CountryName'] ?? j['country']?j['name'] ?? j['country_name']);

    String status = 'scheduled';
    final ended = j['Ended'] ?? j['ended'];
    final st = j['Status'] ?? j['status'];
    final isLive = j['Islive'] ?? j['live'];

    if (ended == true || st == 'finished' || st == 'ended') status = 'finished';
    if (isLive == true || st == 'live') status = 'live';

    return Match(
      id: id,
      startTime: start.toLocal(),
      home: home,
      away: away,
      leagueName: leagueName,
      countryName: countryName,
      status: status,
    );
  }
}