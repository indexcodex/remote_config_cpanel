Map<String, T> sortMapByKeys<T>(
  Map<String, T> dataMap, {
  bool isAscending = true,
}) {
  return Map.fromEntries(
    dataMap.entries.toList()..sort(
      (a, b) => isAscending ? a.key.compareTo(b.key) : b.key.compareTo(a.key),
    ),
  );
}
