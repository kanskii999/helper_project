class Recipe {
  final String id;
  final String title;
  final String category;
  final int cookTimeMinutes;
  final String imageUrl;
  final List<String> ingredients;
  final List<String> steps;
  const Recipe({required this.id, required this.title, required this.category, required this.cookTimeMinutes, required this.imageUrl, required this.ingredients, required this.steps});
}