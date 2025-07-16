// models/leader_model.dart
class LeaderModel {
  final String name;
  final String position;
  final String country;
  final String imageUrl;
  final int totalPositiveVote;
  final int totalNegetiveVote;

  LeaderModel({
    required this.name,
    required this.position,
    required this.country,
    required this.imageUrl,
    required this.totalPositiveVote,
    required this.totalNegetiveVote,
  });

  factory LeaderModel.fromMap(Map<String, dynamic> map) {
    return LeaderModel(
      name: map['name'] ?? '',
      position: map['role'] ?? '',
      country: map['country'] ?? '',
      imageUrl: map['image'] ?? '',
      totalPositiveVote: map['totalPositiveVote'] ?? 0,
      totalNegetiveVote: map['totalNegetiveVote'] ?? 0,
    );
  }
}
