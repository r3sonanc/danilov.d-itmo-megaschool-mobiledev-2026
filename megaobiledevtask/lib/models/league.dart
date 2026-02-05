class League {
  final int id;
  final String name;
  final String country;

  League({required this.id, required this.name, required this.country});

  factory League.fromJson(Map<String, dynamic> j) {
    final id = (j['Id'] ?? j['id'] ?? j['LeagueId'] ?? j['league.id'] ?? 0) as int;
    final name = (j['Name'] ?? j['name'] ?? j['LeagueName'] ?? '').toString();
    final country = (j['Country'] ?? j['country'] ?? j['CountryName'] ?? '').toString();
    return League(id: id, name: name, country: country);
  }

  @override
  String toString() => '$country: $name';
}