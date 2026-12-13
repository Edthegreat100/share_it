/// Uma opinião sobre um aparelho, escrita por quem o alugou (tabela rating).
class DeviceReview {
  final int stars;
  final String comment;

  /// Data no formato AAAA-MM-DD.
  final String date;
  final String author;

  const DeviceReview({
    required this.stars,
    required this.comment,
    required this.date,
    required this.author,
  });

  String get starsLabel => '★' * stars + '☆' * (5 - stars);

  /// 2026-12-03 -> 3/12/2026
  String get dateLabel {
    final parts = date.split('-');
    if (parts.length != 3) return date;
    return '${int.parse(parts[2])}/${int.parse(parts[1])}/${parts[0]}';
  }
}
