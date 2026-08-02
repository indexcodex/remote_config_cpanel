String spacedToCamel(String value) {
  final words = value
      .trim()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .toList();

  if (words.isEmpty) {
    return '';
  }

  return words.asMap().entries.map((entry) {
    final word = entry.value.toLowerCase();

    if (entry.key == 0) {
      return word;
    }

    return word[0].toUpperCase() + word.substring(1);
  }).join();
}
