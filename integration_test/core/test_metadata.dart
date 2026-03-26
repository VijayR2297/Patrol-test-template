/// Describes a test in a way that is readable in logs and reports.
class TestMetadata {
  const TestMetadata({
    required this.id,
    required this.title,
    this.tags = const <String>[],
    this.owner,
    this.description,
  });

  final String id;
  final String title;
  final List<String> tags;
  final String? owner;
  final String? description;

  /// Builds a standardized name so every test is reported consistently.
  String get displayName {
    final buffer = StringBuffer('[$id] $title');

    if (tags.isNotEmpty) {
      buffer.write(' {${tags.join(', ')}}');
    }

    return buffer.toString();
  }
}
