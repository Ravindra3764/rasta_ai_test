class CourseModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final int lessons;
  final int score;
  // final DateTime createdAt;
  // final DateTime updatedAt;

  CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.lessons,
    required this.score,
    // required this.createdAt,
    // required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'lessons': lessons,
      'score': score,
    };
  }

  // Create from Map
  factory CourseModel.fromMap(Map<String, dynamic> map) {
    return CourseModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
      lessons: map['lessons'] ?? 0,
      score: map['score'] ?? 0,
    );
  }

  // CopyWith method for easy updates
  CourseModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    int? lessons,
    int? score,
  }) {
    return CourseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      lessons: lessons ?? this.lessons,
      score: score ?? this.score,
    );
  }

  @override
  String toString() {
    return 'CourseModel(id: $id, title: $title, category: $category, lessons: $lessons, score: $score)';
  }
}
