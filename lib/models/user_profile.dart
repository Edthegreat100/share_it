class UserProfile {
  final String id;
  final String name;
  final String email;
  final String area;
  final String memberSince;
  final double rating;
  final int reviewCount;

  final List<String> verifiedItems;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.area,
    required this.memberSince,
    required this.rating,
    required this.reviewCount,
    this.verifiedItems = const [],
  });

  bool get isVerified => verifiedItems.isNotEmpty;

  String get initial => name[0];

  String get ratingLabel =>
      '${rating.toStringAsFixed(1).replaceAll('.', ',')} ★ '
      '($reviewCount ${reviewCount == 1 ? 'avaliação' : 'avaliações'})';
}
