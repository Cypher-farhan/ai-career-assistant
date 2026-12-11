class CareerProfileModel {
  final String name, profession, targetRole, learningGoal;
  final double experience;
  final List<String> skills;
  const CareerProfileModel({required this.name, required this.profession, required this.experience, required this.skills, required this.targetRole, required this.learningGoal});
  factory CareerProfileModel.fromJson(Map<String, dynamic> json) => CareerProfileModel(
    name: json['name'] as String, profession: json['profession'] as String,
    experience: (json['experience'] as num).toDouble(),
    skills: List<String>.from(json['skills'] ?? []),
    targetRole: json['target_role'] as String? ?? '', learningGoal: json['learning_goal'] as String? ?? '',
  );
  Map<String, dynamic> toJson() => {'name': name, 'profession': profession, 'experience': experience, 'skills': skills, 'target_role': targetRole, 'learning_goal': learningGoal};
}
