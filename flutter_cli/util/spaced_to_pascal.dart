String spacedToPascal(String value) {
  return value
      .split(RegExp(r'\s+'))
      .map((e) => e[0].toUpperCase() + e.substring(1).toLowerCase())
      .join();
}
