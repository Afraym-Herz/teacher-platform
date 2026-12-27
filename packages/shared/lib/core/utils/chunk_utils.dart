/// Splits lists into chunks matching Firestore batch and `whereIn` limits.
abstract final class ChunkUtils {
  /// Splits [items] into sublists of at most [size] elements.
  static List<List<T>> chunk<T>(List<T> items, int size) {
    assert(size > 0, 'Chunk size must be positive');
    final result = <List<T>>[];
    for (var i = 0; i < items.length; i += size) {
      final end = (i + size < items.length) ? i + size : items.length;
      result.add(items.sublist(i, end));
    }
    return result;
  }
}

