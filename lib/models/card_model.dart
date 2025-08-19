class CardModel {
  final String id;
  final String name;
  final String set;
  final String grade;
  final String imageUrl;
  final String owner;
  final DateTime dateGraded;
  final double estimatedValue;

  CardModel({
    required this.id,
    required this.name,
    required this.set,
    required this.grade,
    required this.imageUrl,
    required this.owner,
    required this.dateGraded,
    required this.estimatedValue,
  });

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      id: json['id'] as String,
      name: json['name'] as String,
      set: json['set'] as String,
      grade: json['grade'] as String,
      imageUrl: json['imageUrl'] as String,
      owner: json['owner'] as String,
      dateGraded: DateTime.parse(json['dateGraded'] as String),
      estimatedValue: (json['estimatedValue'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'set': set,
      'grade': grade,
      'imageUrl': imageUrl,
      'owner': owner,
      'dateGraded': dateGraded.toIso8601String(),
      'estimatedValue': estimatedValue,
    };
  }
}
