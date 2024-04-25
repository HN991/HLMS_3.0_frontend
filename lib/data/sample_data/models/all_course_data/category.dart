class Category {
  final int id;
  final String name;
  final int parent;
  final String path;
  final List<Category> children;

  Category({
    required this.id,
    required this.name,
    required this.parent,
    required this.path,
    this.children = const [],
  });
}
