import 'package:flutter/material.dart'
import 'package:intl/intl.dart'
import '../models/match.dart'

class MatchTile extends StatelessWidget {
  final Match match;
  const MatchTile({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final dt = DateFormat('dd.MM HH:mm').format(match.startTime);
    return ListTile(
      title: Text('${match.home} - ${match.away}', maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text('${match.countryName} + ${match.leagueName}'),
      tralling: Text(dt),
    );
  }
}