class CareerProfileModel {
  final String name, profession;
  final double experience;
  const CareerProfileModel({required this.name, required this.profession, required this.experience});
  factory CareerProfileModel.fromJson(Map<String, dynamic> json) => CareerProfileModel(name: json['name'] as String, profession: json['profession'] as String, experience: (json['experience'] as num).toDouble());
  Map<String, dynamic> toJson() => {'name': name, 'profession': profession, 'experience': experience};
}
