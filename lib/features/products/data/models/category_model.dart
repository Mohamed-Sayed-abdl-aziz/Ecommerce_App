class CategoryModel {
  const CategoryModel({required this.slug, required this.name});

  final String slug;
  final String name;

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      slug: json['slug'] as String,
      name: json['name'] as String,
    );
  }
}
