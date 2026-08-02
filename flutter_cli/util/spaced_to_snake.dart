String spacedToSnake(String value) {
  return value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), '_');
}
