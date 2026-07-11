class Meal {
  final String name;
  final String time;
  final int calories;
  final int? proteins;
  final int? fat;
  final int? caribs;
  final int? fiber;

  const Meal({
    required this.name,
    required this.time,
    required this.calories,
    this.proteins,
    this.fat,
    this.caribs,
    this.fiber,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'time': time,
      'calories': calories,
      'proteins': proteins,
      'fat': fat,
      'caribs': caribs,
      'fiber': fiber,
    };
  }

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      name: json['name'] as String,
      time: json['time'] as String,
      calories: (json['calories'] as num).toInt(),
      proteins: json['proteins'] != null
          ? (json['proteins'] as num).toInt()
          : null,
      fat: json['fat'] != null
          ? (json['fat'] as num).toInt()
          : null,
      caribs: json['caribs'] != null
          ? (json['caribs'] as num).toInt()
          : null,
      fiber: json['fiber'] != null
          ? (json['fiber'] as num).toInt()
          : null,
    );
  }
}